import assert from 'node:assert/strict';
import { once } from 'node:events';
import { createServer } from 'node:http';
import { spawn } from 'node:child_process';
import test from 'node:test';
import { createSnapshotListener } from './api.mjs';

const snapshot = (sequence, prompt = 'Synthetic question') => ({
  sessionID: 'session-a', classID: 'class-a', sequence, step: { prompt }, role: 'display',
});
const json = (payload, status) => Response.json(payload, { status });
const sse = (events) => new Response(events.map(([event, data]) => (
  'event: ' + event + '\ndata: ' + JSON.stringify(data) + '\n\n'
)).join(''), { headers: { 'Content-Type': 'text/event-stream' } });
const display = {
  operation: 'display', scope: { sessionID: 'session-a' },
  credential: async () => ({ displayToken: 'display-only' }),
};

test('two failed stream connections fall back to fresh scoped snapshots', { timeout: 2000 }, async (t) => {
  const original = globalThis.fetch;
  t.after(() => { globalThis.fetch = original; });
  let attempts = 0;
  let reads = 0;
  const seen = [];
  globalThis.fetch = async (path, input) => {
    assert.equal(path, '/teacher/live/api');
    assert.deepEqual(JSON.parse(input.body), { operation: 'display', sessionID: 'session-a' });
    assert.equal(input.headers.get('authorization'), null);
    assert.equal(input.headers.get('x-okiri-display-token'), 'display-only');
    if (input.headers.get('accept') === 'text/event-stream') {
      attempts += 1;
      return json({ error: 'live_class_unavailable' }, 503);
    }
    return json(snapshot(++reads));
  };
  await new Promise((resolve, reject) => {
    const listener = createSnapshotListener({
      ...display, delay: 5, receive: value => seen.push(value.sequence),
      connection(state) { if (state === 'polling' && reads >= 4) { listener.stop(); resolve(); } },
      denied: () => reject(new Error('unexpected_denial')), failed: () => reject(new Error('polling_failed')),
    });
    t.after(listener.stop);
  });
  assert.equal(attempts, 2);
  assert.deepEqual(seen, [1, 2, 3, 4]);
});

test('refresh hides the obsolete projection and scoped read wins over out-of-order notifications', { timeout: 2000 }, async (t) => {
  const original = globalThis.fetch;
  t.after(() => { globalThis.fetch = original; });
  let reads = 0;
  let streams = 0;
  const state = [];
  globalThis.fetch = async (path, input) => {
    if (input.headers.get('accept') !== 'text/event-stream') {
      reads += 1;
      return json(reads === 1 ? snapshot(8, 'Old count') : snapshot(8, 'Updated count'));
    }
    streams += 1;
    return streams === 1
      ? sse([['snapshot', snapshot(7, 'Late message')], ['snapshot', snapshot(8, 'Duplicate')],
        ['error', { error: 'refresh_required' }]])
      : sse([['error', { error: 'scope_denied' }]]);
  };
  await new Promise((resolve, reject) => {
    const listener = createSnapshotListener({
      ...display, receive: value => state.push(value.step.prompt),
      invalidate: () => state.push('cleared'), connection() {},
      denied() { listener.stop(); resolve(); }, failed: () => reject(new Error('refresh_failed')),
    });
    t.after(listener.stop);
  });
  assert.deepEqual(state, ['Old count', 'cleared', 'Updated count']);
});

test('standalone routes proxy only the allowed services and do not leak credentials into shell pages', { timeout: 5000 }, async (t) => {
  const upstream = createServer(async (request, response) => {
    const pieces = [];
    for await (const piece of request) pieces.push(piece);
    response.writeHead(200, { 'Content-Type': 'application/json' });
    response.end(JSON.stringify({
      url: request.url,
      body: pieces.length ? JSON.parse(Buffer.concat(pieces)) : null,
      auth: request.headers.authorization ?? null,
      display: request.headers['x-okiri-display-token'] ?? null,
    }));
  });
  upstream.listen(0, '127.0.0.1');
  await once(upstream, 'listening');
  t.after(() => upstream.close());
  const local = 'http://127.0.0.1:' + upstream.address().port;
  const web = spawn(process.execPath, [new URL('server.mjs', import.meta.url).pathname], {
    env: { ...process.env, LIVE_AUTH_URL: local + '/auth/v1', LIVE_API_URL: local + '/rpc/live',
      LIVE_SUPABASE_PUBLIC_KEY: 'synthetic-public', LIVE_WEB_HOST: '127.0.0.1', LIVE_WEB_PORT: '0' },
  });
  t.after(() => web.kill());
  const [ready] = await once(web.stdout, 'data');
  const url = new URL(String(ready).match(/http:\/\/[^\s]+/)[0]);
  const route = url.href;
  const hostPage = await fetch(route);
  assert.equal(hostPage.headers.get('cache-control'), 'private, no-store');
  assert.match(await hostPage.text(), /Authentication code/);
  const displayPage = await fetch(route + '/display');
  const html = await displayPage.text();
  assert.match(html, /Connect projector/);
  assert.doesNotMatch(html, /Authentication code|rubric|Sign out|Close step/);
  assert.equal(displayPage.headers.get('referrer-policy'), 'no-referrer');

  const result = await fetch(route + '/api', {
    method: 'POST', headers: { 'X-Okiri-Display-Token': 'display-only' },
    body: JSON.stringify({ operation: 'display', sessionID: 'session-a' }),
  }).then(response => response.json());
  assert.equal(result.url, '/rpc/live');
  assert.equal(result.display, 'display-only');
  assert.equal(result.auth, null);

  const authReply = await fetch(route + '/auth/token?grant_type=password', {
    method: 'POST', body: JSON.stringify({ email: 'synthetic@example.invalid', password: 'local-only' }),
  }).then(response => response.json());
  assert.equal(authReply.url, '/auth/v1/token?grant_type=password');
  assert.equal((await fetch(route + '/auth/admin/users')).status, 404);
  assert.equal((await fetch(route + '/api', { method: 'POST', headers: { 'Sec-Fetch-Site': 'cross-site' } })).status, 403);
});
