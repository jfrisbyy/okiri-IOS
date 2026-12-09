import { createServer } from 'node:http';
import { readFile } from 'node:fs/promises';
import { Readable } from 'node:stream';

const root = '/teacher/live';
const assets = new Map([
  [root, ['host.html', 'text/html; charset=utf-8']],
  [root + '/display', ['display.html', 'text/html; charset=utf-8']],
  [root + '/host.mjs', ['host.mjs', 'text/javascript; charset=utf-8']],
  [root + '/display.mjs', ['display.mjs', 'text/javascript; charset=utf-8']],
  [root + '/api.mjs', ['api.mjs', 'text/javascript; charset=utf-8']],
  [root + '/view.mjs', ['view.mjs', 'text/javascript; charset=utf-8']],
  [root + '/style.css', ['style.css', 'text/css; charset=utf-8']],
]);

function upstreamURL(value, name) {
  if (!value) throw new Error(name + ' is required.');
  const url = new URL(value);
  if (url.username || url.password || url.search || url.hash) throw new Error(name + ' is invalid.');
  if (url.protocol !== 'https:' && !(
    url.protocol === 'http:' && ['127.0.0.1', 'localhost', '[::1]'].includes(url.hostname)
  )) throw new Error(name + ' requires HTTPS away from loopback.');
  return url;
}

const auth = upstreamURL(process.env.LIVE_AUTH_URL, 'LIVE_AUTH_URL');
const live = upstreamURL(process.env.LIVE_API_URL, 'LIVE_API_URL');
const key = process.env.LIVE_SUPABASE_PUBLIC_KEY;
if (!key) throw new Error('LIVE_SUPABASE_PUBLIC_KEY is required.');

const securityHeaders = {
  'Cache-Control': 'private, no-store',
  'Content-Security-Policy': "default-src 'none'; style-src 'self'; script-src 'self'; connect-src 'self'; img-src 'self' data:; media-src 'self'; base-uri 'none'; object-src 'none'; frame-ancestors 'none'; form-action 'self'",
  'Referrer-Policy': 'no-referrer',
  'X-Content-Type-Options': 'nosniff',
  'X-Frame-Options': 'DENY',
  'X-Robots-Tag': 'noindex, nofollow',
  'Permissions-Policy': 'camera=(), microphone=(), geolocation=()',
};

function jsonError(response, status, error) {
  response.writeHead(status, { 'Content-Type': 'application/json' });
  response.end(JSON.stringify({ error }));
}

function routeAuth(url, method) {
  const name = url.pathname.slice((root + '/auth').length);
  if (name === '/token' && method === 'POST') {
    const grant = url.searchParams.get('grant_type');
    if (['password', 'refresh_token'].includes(grant)) return name + '?grant_type=' + grant;
  }
  if ((name === '/user' && method === 'GET') ||
      (name === '/logout' && method === 'POST') ||
      (method === 'POST' && /^\/factors\/[a-z0-9-]+\/(challenge|verify)$/i.test(name))) return name;
  return null;
}

async function proxy(request, response, destination, displayOnly) {
  const headers = { apikey: key, accept: request.headers.accept === 'text/event-stream' ? 'text/event-stream' : 'application/json' };
  const bearer = request.headers.authorization;
  if (typeof bearer === 'string' && bearer.startsWith('Bearer ')) headers.authorization = bearer;
  const display = request.headers['x-okiri-display-token'];
  if (displayOnly && typeof display === 'string' && display.length <= 1024) headers['x-okiri-display-token'] = display;
  if (request.method === 'POST') headers['content-type'] = 'application/json';
  const abort = new AbortController();
  response.on('close', () => abort.abort());
  try {
    const chunks = [];
    let bytes = 0;
    for await (const chunk of request) {
      bytes += chunk.byteLength;
      if (bytes > 128 * 1024) {
        jsonError(response, 413, 'request_too_large');
        return;
      }
      chunks.push(chunk);
    }
    const upstream = await fetch(destination, {
      method: request.method, headers, redirect: 'error', signal: abort.signal,
      ...(request.method === 'POST' ? { body: Buffer.concat(chunks) } : {}),
    });
    const contentType = upstream.headers.get('content-type') ?? '';
    const sse = contentType.startsWith('text/event-stream');
    if (!sse && contentType && !contentType.startsWith('application/json')) {
      jsonError(response, 502, 'unexpected_upstream_response');
      return;
    }
    response.writeHead(upstream.status, {
      'Content-Type': sse ? 'text/event-stream' : 'application/json',
      ...(sse ? { 'X-Accel-Buffering': 'no' } : {}),
    });
    if (!upstream.body) { response.end(); return; }
    const body = Readable.fromWeb(upstream.body);
    body.on('error', () => response.end());
    body.pipe(response);
  } catch {
    if (!response.destroyed && !response.headersSent) jsonError(response, 502, 'service_unavailable');
    else response.end();
  }
}

const server = createServer(async (request, response) => {
  for (const [name, value] of Object.entries(securityHeaders)) response.setHeader(name, value);
  const url = new URL(request.url, 'http://teacher.invalid');
  if (request.method === 'GET' && assets.has(url.pathname)) {
    const [file, type] = assets.get(url.pathname);
    response.writeHead(200, { 'Content-Type': type });
    response.end(await readFile(new URL(file, import.meta.url)));
    return;
  }
  if (request.headers['sec-fetch-site'] === 'cross-site') { jsonError(response, 403, 'origin_denied'); return; }
  if (request.method === 'POST' && url.pathname === root + '/api') {
    await proxy(request, response, live, true);
    return;
  }
  if (url.pathname.startsWith(root + '/auth/')) {
    const path = routeAuth(url, request.method);
    if (path) {
      await proxy(request, response, auth.href.replace(/\/$/, '') + path, false);
      return;
    }
  }
  jsonError(response, 404, 'not_found');
});

const host = process.env.LIVE_WEB_HOST || '127.0.0.1';
server.listen(Number(process.env.LIVE_WEB_PORT || 8787), host, () => {
  const address = server.address();
  console.log('Teacher and projector routes ready at http://' + host + ':' + address.port + root);
});
