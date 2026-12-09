const root = '/teacher/live';
const terminal = (status) => [401, 403, 404].includes(status);
const streamError = { authentication_required: 401, scope_denied: 403, session_unavailable: 404 };

export class RequestError extends Error {
  constructor(status, code = '') {
    super(code);
    this.status = status;
  }
}

async function request(path, { input, bearer, displayToken, signal, events } = {}) {
  const headers = new Headers({ Accept: events ? 'text/event-stream' : 'application/json' });
  if (input !== undefined) headers.set('Content-Type', 'application/json');
  if (bearer) headers.set('Authorization', 'Bearer ' + bearer);
  if (displayToken) headers.set('X-Okiri-Display-Token', displayToken);
  const response = await fetch(root + path, {
    headers, signal, cache: 'no-store', credentials: 'omit',
    ...(input === undefined ? {} : { method: 'POST', body: JSON.stringify(input) }),
  });
  if (!response.ok) {
    const data = await response.json().catch(() => null);
    throw new RequestError(response.status, typeof data?.error === 'string' ? data.error : '');
  }
  return events ? response.body : response.json().catch(() => ({}));
}

export function auth(path, options) {
  return request('/auth' + path, options);
}

export function live(operation, values, options = {}) {
  return request('/api', { ...options, input: { operation, ...values } });
}

export function createSnapshotListener({ operation, scope, credential, receive, connection, denied, failed, invalidate, delay = 2000 }) {
  const controller = new AbortController();
  let lastSequence = -1;
  let updating = 0;
  let wakes = 0;

  function take(snapshot, authoritative = false) {
    if (controller.signal.aborted || !Number.isSafeInteger(snapshot?.sequence)) return false;
    if (snapshot.sessionID !== scope.sessionID || (scope.classID && snapshot.classID !== scope.classID)) return false;
    if (snapshot.sequence < lastSequence) return false;
    if (snapshot.sequence === lastSequence && !authoritative) return true;
    lastSequence = snapshot.sequence;
    receive(snapshot);
    return true;
  }

  const fetchSnapshot = async () => {
    const marker = ++updating;
    const snapshot = await live(operation, scope, { ...await credential(), signal: controller.signal });
    if (marker === updating) take(snapshot, true);
  };

  async function watch() {
    const readable = await live(operation, scope, { ...await credential(), signal: controller.signal, events: true });
    if (!readable) throw new Error('empty_stream');
    const reader = readable.pipeThrough(new TextDecoderStream()).getReader();
    let buffered = '';
    let eventType = '';
    let eventData = [];
    try {
      for (;;) {
        const { done, value } = await reader.read();
        if (done) throw new Error('closed_stream');
        buffered += value;
        for (let lineEnd = buffered.indexOf('\n'); lineEnd >= 0; lineEnd = buffered.indexOf('\n')) {
          const line = buffered.slice(0, lineEnd).replace(/\r$/, '');
          buffered = buffered.slice(lineEnd + 1);
          if (line.startsWith('event:')) eventType = line.slice(6).trim();
          if (line.startsWith('data:')) eventData.push(line.slice(5).trimStart());
          if (line !== '' || eventData.length === 0) continue;
          const data = JSON.parse(eventData.join('\n'));
          eventData = [];
          if (eventType === 'error') throw new RequestError(streamError[data.error] ?? 503, data.error);
          eventType = '';
          if (lastSequence >= 0 && data.sequence > lastSequence + 1) await fetchSnapshot();
          if (take(data)) connection('live');
        }
      }
    } finally {
      reader.cancel().catch(() => {});
    }
  }

  function wait() {
    return new Promise(resolve => {
      const complete = () => {
        clearTimeout(timer);
        controller.signal.removeEventListener('abort', complete);
        resolve();
      };
      const timer = setTimeout(complete, delay);
      controller.signal.addEventListener('abort', complete, { once: true });
    });
  }

  async function run() {
    try {
      while (wakes < 2 && !controller.signal.aborted) {
        try {
          await fetchSnapshot();
          await watch();
        } catch (error) {
          if (terminal(error.status)) throw error;
          if (controller.signal.aborted) return;
          if (error.message === 'refresh_required') {
            invalidate?.();
            continue;
          }
          wakes += 1;
          connection('reconnecting');
        }
      }
      while (!controller.signal.aborted) {
        try {
          await fetchSnapshot();
          connection('polling');
        } catch (error) {
          if (terminal(error.status)) throw error;
          if (!controller.signal.aborted) failed();
        }
        if (!controller.signal.aborted) await wait();
      }
    } catch (error) {
      if (controller.signal.aborted) return;
      if (terminal(error.status)) denied();
      else failed();
    }
  }

  run();
  return { stop: () => controller.abort(), take };
}
