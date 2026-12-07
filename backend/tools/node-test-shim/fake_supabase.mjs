// A chainable fake of supabase-js: every query is recorded; a resolver decides the result.
export const log = [];
export let resolver = () => ({ data: [], error: null, count: 0 });
export let rpcResolver = () => ({ data: null, error: null });
export let users = {};
export function setResolver(f) { resolver = f; }
export function setRpcResolver(f) { rpcResolver = f; }
export function setUsers(u) { users = u; }
function builder(table) {
  const calls = [];
  const b = new Proxy({}, {
    get(_t, prop) {
      if (prop === "then") {
        const result = resolver(table, calls);
        log.push({ table, calls: calls.map((c) => c[0]), result });
        return (res, rej) => Promise.resolve(result).then(res, rej);
      }
      return (...args) => { calls.push([prop, args]); return b; };
    },
  });
  return b;
}
export function createClient() {
  return {
    from: (table) => builder(table),
    rpc: (name, args) => { const r = rpcResolver(name, args); log.push({ rpc: name, args }); return Promise.resolve(r); },
    auth: { getUser: (token) => Promise.resolve(users[token] ? { data: { user: { id: users[token], is_anonymous: false } }, error: null } : { data: { user: null }, error: { message: "bad jwt" } }) },
  };
}
