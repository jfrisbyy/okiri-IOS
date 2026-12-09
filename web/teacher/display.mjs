import { createSnapshotListener } from './api.mjs';
import { connectionLabel, countdown, phaseLabel, showStage } from './view.mjs';

const pairing = document.querySelector('#pairing');
const form = document.querySelector('#display-pair');
const feedback = document.querySelector('#display-feedback');
const presentation = document.querySelector('#presentation');
const phase = document.querySelector('#display-phase');
const stage = document.querySelector('#display-stage');
const connection = document.querySelector('#display-connection');
const setTimer = countdown(document.querySelector('#display-timer'));
let listener;

function reset(message) {
  listener?.stop();
  listener = undefined;
  setTimer(null);
  stage.replaceChildren();
  phase.textContent = '';
  connection.textContent = '';
  presentation.hidden = true;
  pairing.hidden = false;
  feedback.textContent = message;
  form.elements.code.focus();
}

function pair(raw) {
  const code = raw.trim();
  const end = code.indexOf('.');
  const sessionID = code.slice(0, end);
  const displayToken = code.slice(end + 1);
  if (end <= 0 || !displayToken || code.length > 1100 || !/^[a-z0-9-]+$/i.test(sessionID)) {
    reset('Enter the display code supplied by the teacher.');
    return;
  }
  listener?.stop();
  form.reset();
  feedback.textContent = 'Connecting…';
  listener = createSnapshotListener({
    operation: 'display', scope: { sessionID }, credential: () => ({ displayToken }),
    receive(snapshot) {
      if (snapshot.role !== 'display') { reset('This code did not open a projector session.'); return; }
      if (snapshot.phase === 'ended' || snapshot.phase === 'idle') { reset('Live class has ended.'); return; }
      pairing.hidden = true;
      presentation.hidden = false;
      phase.textContent = phaseLabel[snapshot.phase] ?? '';
      showStage(stage, snapshot, true);
      setTimer(snapshot);
    },
    invalidate() {
      stage.replaceChildren();
      stage.textContent = 'Updating the presentation…';
      setTimer(null);
    },
    connection(state) {
      if (state === 'reconnecting') {
        stage.replaceChildren();
        setTimer(null);
      }
      connection.textContent = state === 'live' ? '' : connectionLabel[state];
    },
    denied() { reset('This display code is no longer active. Ask the teacher for a new code.'); },
    failed() {
      pairing.hidden = false;
      presentation.hidden = true;
      setTimer(null);
      stage.replaceChildren();
      feedback.textContent = 'The projector lost its connection. Enter the current code to reconnect.';
    },
  });
}

form.addEventListener('submit', (event) => {
  event.preventDefault();
  pair(form.elements.code.value);
});
const fragment = location.hash.slice(1);
if (fragment) {
  history.replaceState(null, '', location.pathname);
  try { pair(decodeURIComponent(fragment)); }
  catch { reset('Enter the display code supplied by the teacher.'); }
}
window.addEventListener('pagehide', () => listener?.stop());
window.addEventListener('pageshow', (event) => {
  if (event.persisted) reset('Enter the current display code to reconnect.');
});
