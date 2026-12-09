// Local transport only. Auth, PostgREST and Storage verify each forwarded bearer token.
const [auth, rest, storage, portFile] = Deno.args;
const services = new Map([["/auth/v1", auth], ["/rest/v1", rest], ["/storage/v1", storage]]);
Deno.serve({
  hostname: "127.0.0.1", port: 0,
  onListen: ({ port }) => Deno.writeTextFileSync(portFile, String(port)),
}, async (req) => {
  const url = new URL(req.url);
  for (const [prefix, port] of services) {
    if (!url.pathname.startsWith(prefix + "/")) continue;
    const headers = new Headers(req.headers);
    for (const key of ["host", "connection", "transfer-encoding", "content-length"]) headers.delete(key);
    return await fetch("http://127.0.0.1:" + port + url.pathname.slice(prefix.length) + url.search, {
      method: req.method, body: req.body, headers, redirect: "manual",
    });
  }
  return new Response(null, { status: 404 });
});
