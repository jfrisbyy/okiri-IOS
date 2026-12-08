// Site and newsletter state behind the shared async store interface (marketing/ideas/store.mjs:
// keyed collections, single docs, append-only logs). FileStore keeps compact JSON/JSONL under
// marketing/state/<package>/, committed, so state survives ephemeral cloud sessions; a Supabase
// adapter with the same methods can replace it.
//
// Site state (state/site/):
//   published.jsonl            one row per published page {id, lang, type, slug, day, fp}
//   languages.json             {<lang>: {first_day}} for the quota ramp
//   questions.jsonl            "How do you say…?" queries, normalised, with counts and the page that answers them
//   reports.log.jsonl          compact gate result per page run
import path from "node:path";
import { FileStore, MemoryStore } from "../../ideas/store.mjs";
import { MARKETING_DIR } from "./config.mjs";

export { FileStore, MemoryStore };

export function siteStore(dir = path.join(MARKETING_DIR, "state", "site")) {
  return new FileStore(dir);
}

/** Dry runs: reads see the committed state, writes stay in memory and are thrown away. */
export class DryRunStore {
  constructor(base) { this.base = base; this.mem = new MemoryStore(); this.touched = new Set(); }
  #mark(k) { this.touched.add(k); }
  async get(coll, id) { return this.touched.has(`c:${coll}`) ? this.mem.get(coll, id) : this.base.get(coll, id); }
  async all(coll) { return this.touched.has(`c:${coll}`) ? this.mem.all(coll) : this.base.all(coll); }
  async #copy(coll) { if (!this.touched.has(`c:${coll}`)) { await this.mem.putMany(coll, await this.base.all(coll)); this.#mark(`c:${coll}`); } }
  async put(coll, doc) { await this.#copy(coll); return this.mem.put(coll, doc); }
  async putMany(coll, docs) { await this.#copy(coll); return this.mem.putMany(coll, docs); }
  async remove(coll, ids) { await this.#copy(coll); return this.mem.remove(coll, ids); }
  async getDoc(name) { return this.touched.has(`d:${name}`) ? this.mem.getDoc(name) : this.base.getDoc(name); }
  async setDoc(name, obj) { this.#mark(`d:${name}`); return this.mem.setDoc(name, obj); }
  async removeDoc(name) { this.#mark(`d:${name}`); return this.mem.removeDoc(name); }
  async listDocs(prefix) { return this.base.listDocs(prefix); }
  async append(log, recs) { return this.mem.append(log, recs); }
  async readLog(log) { return [...(await this.base.readLog(log)), ...(await this.mem.readLog(log))]; }
  async rewriteLog(log, recs) { return this.mem.rewriteLog(log, recs); }
}
