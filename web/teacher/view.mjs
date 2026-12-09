export function node(tag, text, className) {
  const element = document.createElement(tag);
  if (typeof text === 'string') element.textContent = text;
  if (className) element.className = className;
  return element;
}

export const phaseLabel = {
  lobby: 'Lobby', open: 'Step open', closed: 'Step closed',
  revealed: 'Results revealed', ended: 'Session ended',
};

export const stepLabel = {
  card: 'Shared card', poll: 'Poll', quiz: 'Quiz question', exit: 'Exit question',
};

export const connectionLabel = {
  live: 'Live connection', reconnecting: 'Reconnecting…', polling: 'Updating every 2 seconds',
};

export function showStage(container, snapshot, display) {
  const phase = snapshot.phase;
  const step = ['open', 'closed', 'revealed'].includes(phase) ? snapshot.step : null;
  const heading = (display ? 'h1' : 'h3');
  if (!step) {
    const text = phase === 'ended' ? 'Live class has ended.' : 'Waiting for the next step.';
    const status = node(heading, text);
    if (display) status.id = 'display-prompt';
    container.replaceChildren(status);
    return;
  }

  const prompt = node(heading, step.unavailable ? 'This activity is unavailable.' : step.prompt);
  if (display) prompt.id = 'display-prompt';
  if (step.unavailable) {
    container.replaceChildren(prompt);
    return;
  }
  if (snapshot.targetLanguage) prompt.lang = snapshot.targetLanguage;
  const pieces = [node('p', stepLabel[step.kind] ?? 'Activity', 'eyebrow'), prompt];
  if (step.kind === 'card' && typeof step.caption === 'string' && step.caption) {
    const caption = node('p', step.caption);
    if (snapshot.targetLanguage) caption.lang = snapshot.targetLanguage;
    pieces.push(caption);
  }
  if (step.kind !== 'card' && Array.isArray(step.options)) {
    const choices = node('ul', null, 'options');
    choices.setAttribute('aria-label', 'Answer options');
    for (const option of step.options) {
      const text = node('span', option.text);
      if (snapshot.targetLanguage) text.lang = snapshot.targetLanguage;
      const item = node('li');
      item.append(text);
      if (phase === 'revealed' && snapshot.result) {
        const count = snapshot.result.counts?.[option.id];
        const correct = snapshot.result.correctOptionID === option.id;
        if (Number.isInteger(count) || correct) {
          const results = [Number.isInteger(count) ? count + (count === 1 ? ' response' : ' responses') : null,
            correct ? 'Correct answer' : null].filter(Boolean);
          item.append(node('span', results.join(' · '), 'option-value'));
        }
      }
      choices.append(item);
    }
    pieces.push(choices);
  }
  if (phase === 'revealed' && ['teams', 'individual'].includes(snapshot.board?.mode) &&
      Array.isArray(snapshot.board.leaders) && snapshot.board.leaders.length > 0) {
    const board = node('ol', null, 'leader-list');
    for (const row of snapshot.board.leaders.slice(0, 5)) {
      if (typeof row.name !== 'string' || !Number.isFinite(row.points) || !Number.isInteger(row.rank)) continue;
      const result = node('li', null);
      result.append(node('span', `${row.rank}. ${row.name}`), node('span', `${row.points} points`));
      board.append(result);
    }
    if (board.childElementCount) pieces.push(node('h2', snapshot.board.mode === 'teams' ? 'Team scores' : 'Top scores'), board);
  }
  container.replaceChildren(...pieces);
}

export function countdown(element) {
  let interval;
  return (snapshot) => {
    clearInterval(interval);
    element.textContent = '';
    const step = snapshot?.step;
    if (snapshot?.phase !== 'open' || step?.showCountdown !== true) return;
    const deadline = Date.parse(step?.closesAt);
    const serverTime = Date.parse(snapshot.serverTime);
    if (!Number.isFinite(deadline) || !Number.isFinite(serverTime)) return;
    const received = performance.now();
    function update() {
      const seconds = Math.max(0, Math.ceil((deadline - serverTime - (performance.now() - received)) / 1000));
      element.textContent = seconds === 0 ? 'Time is up' : seconds + ' seconds remaining';
      if (seconds === 0) clearInterval(interval);
    }
    interval = setInterval(update, 250);
    update();
  };
}
