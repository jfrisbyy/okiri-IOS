// Storage behind one small async interface, so a Supabase adapter can replace the files later.
//
//   collections (keyed docs):  get / put / putMany / remove / all
//   single docs:               getDoc / setDoc / removeDoc
//   append-only logs:          append / readLog / rewriteLog
//
// FileStore keeps everything under one directory (marketing/state/ideas by default), committed to
// git so state survives ephemeral cloud sessions:
//   <coll>.jsonl       one doc per line, sorted by id (small diffs)
//   <name>.json        single docs (e.g. taste.json, orders/<day>.json)
//   <log>.log.jsonl    append-only event lines
// MemoryStore has the same interface for tests.

import fs from "node:fs";
import path from "node:path";

function writeAtomic(file, text) {
  fs.mkdirSync(path.dirname(file), { recursive: true });
  const tmp = `${file}.${process.pid}.tmp`;
  fs.writeFileSync(tmp, text);
  fs.renameSync(tmp, file);
}

function safeName(name) {
  if (!/^[a-z0-9][a-z0-9_\-/.]*$/i.test(name) || name.includes("..")) throw new Error(`bad store name: ${name}`);
  return name;
}

export class FileStore {
  constructor(dir) {
    this.dir = dir;
  }

  #collFile(coll) { return path.join(this.dir, `${safeName(coll)}.jsonl`); }
  #docFile(name) { return path.join(this.dir, `${safeName(name)}.json`); }
  #logFile(log) { return path.join(this.dir, `${safeName(log)}.log.jsonl`); }

  #readLines(file) {
    if (!fs.existsSync(file)) return [];
    return fs.readFileSync(file, "utf8").split("\n").filter((l) => l.trim()).map((l) => JSON.parse(l));
  }

  #readColl(coll) {
    const map = new Map();
    for (const doc of this.#readLines(this.#collFile(coll))) map.set(doc.id, doc);
    return map;
  }

  #writeColl(coll, map) {
    const file = this.#collFile(coll);
    if (map.size === 0) {
      if (fs.existsSync(file)) fs.unlinkSync(file);
      return;
    }
    const ids = [...map.keys()].sort();
    writeAtomic(file, ids.map((id) => JSON.stringify(map.get(id))).join("\n") + "\n");
  }

  async get(coll, id) { return this.#readColl(coll).get(id) ?? null; }
  async all(coll) { return [...this.#readColl(coll).values()]; }
  async put(coll, doc) { return this.putMany(coll, [doc]); }
  async putMany(coll, docs) {
    const map = this.#readColl(coll);
    for (const d of docs) {
      if (!d?.id) throw new Error("doc needs an id");
      map.set(d.id, d);
    }
    this.#writeColl(coll, map);
  }
  async remove(coll, ids) {
    const map = this.#readColl(coll);
    for (const id of [].concat(ids)) map.delete(id);
    this.#writeColl(coll, map);
  }

  async getDoc(name) {
    const f = this.#docFile(name);
    return fs.existsSync(f) ? JSON.parse(fs.readFileSync(f, "utf8")) : null;
  }
  async setDoc(name, obj) { writeAtomic(this.#docFile(name), JSON.stringify(obj, null, 1) + "\n"); }
  async removeDoc(name) {
    const f = this.#docFile(name);
    if (fs.existsSync(f)) fs.unlinkSync(f);
  }
  async listDocs(prefix) {
    const dir = path.join(this.dir, safeName(prefix));
    if (!fs.existsSync(dir)) return [];
    return fs.readdirSync(dir).filter((n) => n.endsWith(".json")).map((n) => `${prefix}/${n.replace(/\.json$/, "")}`).sort();
  }

  async append(log, records) {
    const recs = [].concat(records);
    if (recs.length === 0) return;
    const file = this.#logFile(log);
    fs.mkdirSync(path.dirname(file), { recursive: true });
    fs.appendFileSync(file, recs.map((r) => JSON.stringify(r)).join("\n") + "\n");
  }
  async readLog(log) { return this.#readLines(this.#logFile(log)); }
  async rewriteLog(log, records) {
    const file = this.#logFile(log);
    if (records.length === 0) {
      if (fs.existsSync(file)) fs.unlinkSync(file);
      return;
    }
    writeAtomic(file, records.map((r) => JSON.stringify(r)).join("\n") + "\n");
  }
}

export class MemoryStore {
  constructor() {
    this.colls = new Map();
    this.docs = new Map();
    this.logs = new Map();
  }
  #c(coll) {
    if (!this.colls.has(coll)) this.colls.set(coll, new Map());
    return this.colls.get(coll);
  }
  #clone(v) { return v == null ? v : structuredClone(v); }
  async get(coll, id) { return this.#clone(this.#c(coll).get(id)) ?? null; }
  async all(coll) { return [...this.#c(coll).values()].map((d) => this.#clone(d)); }
  async put(coll, doc) { return this.putMany(coll, [doc]); }
  async putMany(coll, docs) { for (const d of docs) this.#c(coll).set(d.id, this.#clone(d)); }
  async remove(coll, ids) { for (const id of [].concat(ids)) this.#c(coll).delete(id); }
  async getDoc(name) { return this.#clone(this.docs.get(name)) ?? null; }
  async setDoc(name, obj) { this.docs.set(name, this.#clone(obj)); }
  async removeDoc(name) { this.docs.delete(name); }
  async listDocs(prefix) { return [...this.docs.keys()].filter((k) => k.startsWith(`${prefix}/`)).sort(); }
  async append(log, records) {
    if (!this.logs.has(log)) this.logs.set(log, []);
    this.logs.get(log).push(...[].concat(records).map((r) => this.#clone(r)));
  }
  async readLog(log) { return (this.logs.get(log) ?? []).map((r) => this.#clone(r)); }
  async rewriteLog(log, records) { this.logs.set(log, records.map((r) => this.#clone(r))); }
}
