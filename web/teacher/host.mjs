import { auth, createSnapshotListener, live } from './api.mjs';
import { connectionLabel, countdown, node, phaseLabel, showStage, stepLabel } from './view.mjs';

const byID = (id) => document.getElementById(id);
const signIn = byID('sign-in');
const mfa = byID('mfa');
const authStatus = byID('auth-status');
const classChoice = byID('class-choice');
const plan = byID('plan');
const drafts = byID('drafts');
const status = byID('workspace-status');
const sessionFeedback = byID('session-feedback');
const pairStatus = byID('pair-status');
const setTimer = countdown(byID('timer'));
const commandButtons = [...document.querySelectorAll('[data-command]')];
const id = () => crypto.randomUUID();

let access;
let needsMFA;
let refreshing;
let classes = [];
let currentClass;
let snapshot;
let sessionID;
let listener;
let lastStart;
let commands = new Map();
let busy = false;
let pairingGeneration = 0;
let authGeneration = 0;
let pairingTimer;
let pairingBusy = false;

function sessionTokens(response, previous) {
  if (typeof response.access_token !== 'string') throw new Error('invalid_session');
  return {
    bearer: response.access_token,
    refresh: response.refresh_token ?? previous?.refresh,
    expires: 1000 * (response.expires_at ?? Date.now() / 1000 + (response.expires_in ?? 3600)),
  };
}

async function teacherCredential() {
  if (!access) throw new Error('no_session');
  if (access.expires > Date.now() + 30000 || !access.refresh) return { bearer: access.bearer };
  if (!refreshing) {
    const previous = access;
    const operation = auth('/token?grant_type=refresh_token', { input: { refresh_token: previous.refresh } })
      .then(tokens => { if (access === previous) access = sessionTokens(tokens, previous); })
      .finally(() => { if (operation === refreshing) refreshing = undefined; });
    refreshing = operation;
  }
  await refreshing;
  if (!access) throw new Error('no_session');
  return { bearer: access.bearer };
}

async function staff(operation, input = {}) {
  return live(operation, input, await teacherCredential());
}

function clearPair() {
  pairingGeneration += 1;
  clearTimeout(pairingTimer);
  byID('display-code').value = '';
  byID('open-display').href = '/teacher/live/display';
  byID('pair-controls').hidden = true;
  byID('expires').textContent = '';
  pairStatus.textContent = '';
}

function stopSession() {
  listener?.stop();
  listener = undefined;
  sessionID = undefined;
  snapshot = undefined;
  commands = new Map();
  clearPair();
  setTimer(null);
  byID('stage').replaceChildren();
  byID('connection').textContent = '';
  sessionFeedback.textContent = '';
  byID('session').hidden = true;
}

function signOut(message = '') {
  authGeneration += 1;
  const previous = access ?? needsMFA?.tokens;
  access = undefined;
  needsMFA = undefined;
  refreshing = undefined;
  currentClass = undefined;
  classes = [];
  stopSession();
  byID('workspace').hidden = true;
  byID('sign-out').hidden = true;
  byID('sign-in-panel').hidden = false;
  signIn.hidden = false;
  mfa.hidden = true;
  signIn.reset();
  mfa.reset();
  authStatus.textContent = message;
  if (previous) auth('/logout', { input: {}, bearer: previous.bearer }).catch(() => {});
}

signIn.addEventListener('submit', async (event) => {
  event.preventDefault();
  authStatus.textContent = 'Signing in…';
  const submit = signIn.querySelector('button[type=submit]');
  submit.disabled = true;
  const input = { email: signIn.elements.email.value.trim(), password: signIn.elements.password.value };
  signIn.elements.password.value = '';
  try {
    const tokens = sessionTokens(await auth('/token?grant_type=password', { input }));
    const user = await auth('/user', { bearer: tokens.bearer });
    const factor = user.factors?.find(candidate => candidate.factor_type === 'totp' && candidate.status === 'verified');
    if (!factor) {
      auth('/logout', { input: {}, bearer: tokens.bearer }).catch(() => {});
      authStatus.textContent = 'A verified authenticator is required. Set one up through your school account.';
      return;
    }
    needsMFA = { tokens, factorID: factor.id };
    signIn.hidden = true;
    mfa.hidden = false;
    mfa.elements.code.focus();
    authStatus.textContent = '';
  } catch {
    authStatus.textContent = 'Sign-in failed. Check your school email and password and try again.';
  } finally { submit.disabled = false; }
});

byID('cancel-mfa').addEventListener('click', () => signOut());
byID('sign-out').addEventListener('click', () => signOut());

mfa.addEventListener('submit', async (event) => {
  event.preventDefault();
  if (!needsMFA) return;
  const request = needsMFA;
  const code = mfa.elements.code.value;
  mfa.elements.code.value = '';
  const submit = mfa.querySelector('button[type=submit]');
  submit.disabled = true;
  try {
    const path = '/factors/' + encodeURIComponent(request.factorID);
    const options = { bearer: request.tokens.bearer };
    const challenge = await auth(path + '/challenge', { ...options, input: {} });
    const verified = await auth(path + '/verify', { ...options, input: { challenge_id: challenge.id, code } });
    if (needsMFA !== request) return;
    access = sessionTokens(verified);
    authGeneration += 1;
    needsMFA = undefined;
    byID('sign-in-panel').hidden = true;
    byID('workspace').hidden = false;
    byID('sign-out').hidden = false;
    byID('workspace-title').focus();
    await loadClasses();
  } catch {
    if (needsMFA === request) authStatus.textContent = 'That code did not verify. Try the next code from your authenticator.';
  } finally { submit.disabled = false; }
});

function setMessage(error, target) {
  const message = { 401: 'Sign in again to continue.', 403: 'Your current school access does not allow this action.',
    404: 'This class or live session is no longer available.', 409: 'The session changed. Check the current step and try again.' };
  target.textContent = message[error.status] ?? 'The request didn’t complete. Try again.';
}

async function loadClasses(preferred) {
  const viewing = authGeneration;
  status.textContent = 'Loading classes…';
  try {
    const response = await staff('classes');
    if (authGeneration !== viewing) return;
    classes = (response.classes || []).filter(item => item.role === 'host' && typeof item.name === 'string');
    classChoice.replaceChildren(...classes.map(item => {
      const option = node('option', item.name);
      option.value = item.id;
      return option;
    }));
    if (classes.some(item => item.id === preferred)) classChoice.value = preferred;
    status.textContent = classes.length ? '' : 'No classes available to host with your current school access.';
    selectClass();
  } catch (error) {
    if (authGeneration !== viewing) return;
    stopSession();
    currentClass = undefined;
    byID('editor').hidden = true;
    setMessage(error, status);
  }
}

function selectClass() {
  stopSession();
  const next = classes.find(item => item.id === classChoice.value);
  if (currentClass?.id !== next?.id) {
    drafts.replaceChildren();
    plan.reset();
    lastStart = undefined;
    addDraft('poll');
  }
  currentClass = next;
  byID('editor').hidden = !next;
  const resumable = Boolean(next?.sessionID);
  byID('resume').hidden = !resumable;
  plan.hidden = resumable;
}

classChoice.addEventListener('change', selectClass);
byID('reload-classes').addEventListener('click', () => loadClasses(currentClass?.id));
byID('new-session').addEventListener('click', () => loadClasses(currentClass?.id));
byID('resume').addEventListener('click', () => { if (currentClass?.sessionID) beginSession(currentClass.sessionID); });

function field(parent, label, control) {
  const wrapper = node('label');
  wrapper.append(label, control);
  parent.append(wrapper);
  return control;
}

function textField(name, type, placeholder) {
  const input = node('input');
  input.name = name;
  input.type = type;
  input.required = true;
  if (placeholder) input.placeholder = placeholder;
  return input;
}

function addDraft(kind) {
  const step = node('section', null, 'card draft');
  step.dataset.kind = kind;
  step.dataset.id = id();
  const header = node('header');
  const remove = node('button', 'Remove step', 'quiet');
  remove.type = 'button';
  remove.addEventListener('click', () => {
    const next = step.nextElementSibling?.querySelector('textarea') ?? step.previousElementSibling?.querySelector('textarea');
    step.remove();
    (next ?? document.querySelector('[data-add=poll]')).focus();
  });
  header.append(node('h3', stepLabel[kind]), remove);
  step.append(header);

  const preview = node('button', 'Preview step', 'quiet');
  preview.type = 'button';
  const previewArea = node('div', null, 'stage');
  previewArea.hidden = true;
  previewArea.setAttribute('aria-label', 'Step preview');
  preview.addEventListener('click', () => {
    previewArea.hidden = !previewArea.hidden;
    preview.textContent = previewArea.hidden ? 'Preview step' : 'Hide preview';
    preview.setAttribute('aria-expanded', String(!previewArea.hidden));
    if (previewArea.hidden) return;
    if (step.querySelector('[name=entry]')?.value === 'reviewed' || kind === 'card') {
      previewArea.replaceChildren(node('p', 'The class receives the approved source text when this step opens.'));
    } else {
      showStage(previewArea, { phase: 'open', targetLanguage: currentClass?.targetLanguage, step: {
        kind, prompt: prompt.value.trim() || 'Enter a prompt to preview it.',
        options: [...step.querySelectorAll('[name=option]')].filter(input => input.value.trim()).map(input => ({ text: input.value.trim() })),
      } }, false);
    }
  });
  preview.setAttribute('aria-expanded', 'false');
  const prompt = node('textarea');
  prompt.name = 'prompt';
  prompt.required = kind !== 'card';
  prompt.maxLength = 500;
  const promptLabel = field(step, 'Prompt', prompt).parentElement;

  if (kind === 'card') {
    const references = node('div', null, 'form-row');
    field(references, 'Approved source ID', textField('sourceID', 'text'));
    field(references, 'Source revision', textField('sourceRevision', 'text'));
    step.append(references);
  } else {
    const options = node('fieldset');
    options.append(node('legend', 'Answer options'));
    step.append(options);
    const controls = node('div', null, 'form-row');
    const correct = (kind === 'quiz' || kind === 'exit') ? node('select') : null;
    if (correct) {
      correct.name = 'correct';
      field(controls, 'Correct option', correct);
    }
    const time = textField('seconds', 'number');
    time.min = 5;
    time.max = 300;
    time.value = 25;
    field(controls, 'Time in seconds', time);
    function addOption(focus) {
      const index = options.querySelectorAll('input').length + 1;
      if (index > 4) return;
      const input = textField('option', 'text');
      input.maxLength = 160;
      field(options, 'Option ' + index, input);
      if (correct) {
        const choice = node('option', 'Option ' + index);
        choice.value = 'option-' + index;
        correct.append(choice);
      }
      add.hidden = index === 4;
      if (focus) input.focus();
    }
    const add = node('button', 'Add option', 'quiet');
    add.type = 'button';
    add.addEventListener('click', () => addOption(true));
    options.append(add);
    addOption(false);
    addOption(false);
    step.append(controls);
  }

  if (kind === 'quiz' || kind === 'exit') {
    const review = node('label', null, 'check');
    const checkbox = node('input');
    checkbox.name = 'approved';
    checkbox.type = 'checkbox';
    checkbox.required = true;
    review.append(checkbox, 'Teacher approved');
    step.append(review);
    const entry = node('select');
    entry.name = 'entry';
    for (const [value, text] of [['draft', 'Teacher draft'], ['reviewed', 'Reviewed source']]) {
      const option = node('option', text);
      option.value = value;
      entry.append(option);
    }
    field(header, 'Question source', entry);
    const references = node('div', null, 'form-row');
    const sourceID = field(references, 'Approved source ID', textField('sourceID', 'text'));
    const sourceRevision = field(references, 'Source revision', textField('sourceRevision', 'text'));
    const answers = step.querySelector('fieldset');
    const correct = step.querySelector('[name=correct]');
    function changeSource() {
      const reviewed = entry.value === 'reviewed';
      promptLabel.hidden = reviewed;
      answers.hidden = reviewed;
      correct.parentElement.hidden = reviewed;
      review.hidden = reviewed;
      references.hidden = !reviewed;
      sourceID.disabled = !reviewed;
      sourceRevision.disabled = !reviewed;
      for (const control of [prompt, ...answers.querySelectorAll('input'), correct, checkbox]) control.disabled = reviewed;
      previewArea.hidden = true;
      preview.textContent = 'Preview step';
      preview.setAttribute('aria-expanded', 'false');
    }
    step.append(references);
    changeSource();
    entry.addEventListener('change', changeSource);
  }
  step.append(preview, previewArea);
  drafts.append(step);
  return prompt;
}

for (const button of document.querySelectorAll('[data-add]')) {
  button.addEventListener('click', () => addDraft(button.dataset.add).focus());
}

function plannedSteps() {
  return [...drafts.children].map(step => {
    const value = (name) => step.querySelector('[name=' + name + ']')?.value.trim();
    const kind = step.dataset.kind;
    const options = [...step.querySelectorAll('[name=option]')].map((input, index) => ({
      id: 'option-' + (index + 1), text: input.value.trim()
    }));
    const base = { id: step.dataset.id, kind, prompt: value('prompt'), options };
    if (value('entry') === 'reviewed') {
      if (!value('sourceID') || !value('sourceRevision')) throw new Error('empty_source');
      return { id: base.id, kind, sourceID: value('sourceID'), sourceRevision: value('sourceRevision'),
        seconds: Number(value('seconds')) };
    }
    if (kind === 'card') {
      if (!value('sourceID') || !value('sourceRevision')) throw new Error('empty_card');
      return { ...base, sourceID: value('sourceID'), sourceRevision: value('sourceRevision') };
    }
    if (!base.prompt || options.some(option => !option.text)) throw new Error('empty_step');
    if (kind === 'poll') return { ...base, seconds: Number(value('seconds')) };
    return { ...base, seconds: Number(value('seconds')), correctOptionID: value('correct'),
      approved: Boolean(step.querySelector('[name=approved]')?.checked) };
  });
}

plan.addEventListener('submit', async (event) => {
  event.preventDefault();
  if (!currentClass || busy) return;
  const classID = currentClass.id;
  let steps;
  try { steps = plannedSteps(); }
  catch { status.textContent = 'Complete each prompt, option and approved source before starting.'; return; }
  if (!steps.length) { status.textContent = 'Add at least one step.'; return; }
  const firstExit = steps.findIndex(step => step.kind === 'exit');
  if (firstExit >= 0 && (steps.length - firstExit !== 3 || steps.slice(firstExit).some(step => step.kind !== 'exit'))) {
    status.textContent = 'An exit ticket needs exactly three questions at the end of the session.';
    return;
  }
  const scoring = plan.elements.scoring.value;
  const board = plan.elements.board.value;
  const signature = JSON.stringify({ classID, steps, scoring, board });
  if (lastStart?.signature !== signature) lastStart = { signature, commandID: id() };
  busy = true;
  byID('start').disabled = true;
  classChoice.disabled = true;
  status.textContent = '';
  try {
    const response = await staff('start', { classID, steps, scoring, board, commandID: lastStart.commandID });
    if (currentClass?.id !== classID || !access) return;
    beginSession(response.sessionID);
  } catch (error) {
    if (currentClass?.id === classID) setMessage(error, status);
  } finally {
    busy = false;
    byID('start').disabled = false;
    classChoice.disabled = false;
  }
});

function beginSession(nextSessionID) {
  if (typeof nextSessionID !== 'string' || !currentClass) return;
  stopSession();
  sessionID = nextSessionID;
  const classID = currentClass.id;
  byID('editor').hidden = true;
  byID('session').hidden = false;
  byID('session-title').focus();
  redraw();
  listener = createSnapshotListener({
    operation: 'snapshot', scope: { classID, sessionID }, credential: teacherCredential,
    receive,
    invalidate() {
      snapshot = undefined;
      redraw();
    },
    connection(state) { byID('connection').textContent = connectionLabel[state] ?? ''; },
    denied() {
      stopSession();
      status.textContent = 'Access to this live session ended.';
      byID('editor').hidden = true;
    },
    failed() { sessionFeedback.textContent = 'The live connection is unavailable. Refresh classes to resume.'; },
  });
}

function receive(next) {
  if (next.role !== 'host' || next.sessionID !== sessionID || next.classID !== currentClass?.id ||
      (snapshot && next.sequence < snapshot.sequence)) return;
  snapshot = next;
  if (next.phase === 'ended') clearPair();
  redraw();
}

function redraw() {
  const phase = snapshot?.phase;
  byID('phase-label').textContent = phaseLabel[phase] ?? 'Connecting';
  if (snapshot) showStage(byID('stage'), snapshot, false);
  else byID('stage').replaceChildren(node('p', 'Loading the current step…'));
  setTimer(snapshot);
  const allowed = { lobby: ['open'], open: ['close'], closed: ['reveal'], revealed: ['advance'] }[phase] ?? [];
  if (phase === 'closed' && (snapshot?.step?.kind === 'card' || snapshot?.step?.unavailable)) allowed.push('advance');
  for (const button of commandButtons) {
    const action = button.dataset.command;
    button.hidden = ['end', 'revokeDisplay'].includes(action) ? !phase || phase === 'ended' : !allowed.includes(action);
    button.disabled = busy || (action === 'revokeDisplay' && pairingBusy);
  }
  byID('pair').disabled = !phase || phase === 'ended' || pairingBusy || busy;
  byID('new-session').hidden = phase !== 'ended';
}

for (const button of commandButtons) {
  button.addEventListener('click', async () => {
    if (!snapshot || busy || (button.dataset.command === 'revokeDisplay' && pairingBusy)) return;
    const action = button.dataset.command;
    if (action === 'end' && !window.confirm('End the live session and disconnect its projector?')) return;
    const { classID, sessionID: authorizedSession, sequence } = snapshot;
    const key = sequence + ':' + action;
    if (!commands.has(key)) commands.set(key, id());
    busy = true;
    classChoice.disabled = true;
    for (const command of commandButtons) command.disabled = true;
    byID('pair').disabled = true;
    const feedback = action === 'revokeDisplay' ? pairStatus : sessionFeedback;
    feedback.textContent = '';
    try {
      const response = await staff('command', { classID, sessionID: authorizedSession, action,
        expectedSequence: sequence, commandID: commands.get(key) });
      if (sessionID !== authorizedSession) return;
      listener?.take(response);
      if (action === 'revokeDisplay') {
        clearPair();
        pairStatus.textContent = 'Projector disconnected.';
      }
    } catch (error) {
      if (sessionID !== authorizedSession) return;
      setMessage(error, feedback);
      if (error.status === 409) {
        try { listener?.take(await staff('snapshot', { classID, sessionID: authorizedSession })); }
        catch { /* stream revalidates the current scope */ }
      }
    } finally {
      busy = false;
      classChoice.disabled = false;
      for (const command of commandButtons) {
        command.disabled = command.dataset.command === 'revokeDisplay' && pairingBusy;
      }
      byID('pair').disabled = !snapshot || snapshot.phase === 'ended' || pairingBusy;
      if (!button.hidden && sessionID === authorizedSession) button.focus();
      else if (sessionID === authorizedSession) byID('session-title').focus();
    }
  });
}

byID('pair').addEventListener('click', async () => {
  if (!snapshot || snapshot.phase === 'ended' || busy || pairingBusy) return;
  const button = byID('pair');
  const { classID, sessionID: authorizedSession } = snapshot;
  clearPair();
  const generation = pairingGeneration;
  pairingBusy = true;
  button.disabled = true;
  document.querySelector('[data-command=revokeDisplay]').disabled = true;
  try {
    const result = await staff('pair', { classID, sessionID: authorizedSession });
    if (generation !== pairingGeneration || sessionID !== authorizedSession || snapshot?.phase === 'ended') return;
    if (typeof result.displayToken !== 'string') throw new Error('no_display_token');
    const code = authorizedSession + '.' + result.displayToken;
    byID('display-code').value = code;
    byID('open-display').href = '/teacher/live/display#' + encodeURIComponent(code);
    byID('pair-controls').hidden = false;
    byID('open-display').focus();
    const deadline = Date.parse(result.expiresAt);
    if (Number.isFinite(deadline)) {
      byID('expires').textContent = 'Expires at ' + new Date(deadline).toLocaleTimeString() + '.';
      pairingTimer = setTimeout(() => {
        clearPair();
        pairStatus.textContent = 'The display code expired. Pair again to replace it.';
      }, Math.max(0, deadline - Date.now()));
    }
  } catch (error) {
    if (generation === pairingGeneration) setMessage(error, pairStatus);
  } finally {
    pairingBusy = false;
    button.disabled = !snapshot || snapshot.phase === 'ended' || busy;
    document.querySelector('[data-command=revokeDisplay]').disabled = busy;
  }
});

byID('copy').addEventListener('click', async () => {
  const input = byID('display-code');
  if (!input.value) return;
  try {
    await navigator.clipboard.writeText(input.value);
    pairStatus.textContent = 'Display code copied.';
  } catch {
    input.select();
    pairStatus.textContent = 'Copy the selected display code.';
  }
});

window.addEventListener('pagehide', () => listener?.stop());
window.addEventListener('pageshow', (event) => {
  if (event.persisted && sessionID) beginSession(sessionID);
});
