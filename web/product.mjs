// Product pages ship in both the landing and full builds.
export const productNav = [
  ["/how-it-works/", "How it works"],
  ["/languages/", "Languages"],
  ["/demo/", "Try a lesson"],
];

const demoLessons = [
  {
    id: "spanish-market", lang: "es", language: "Spanish", situation: "At the market",
    setup: "You have picked out some oranges and want to ask the vendor what they cost.",
    line: "¿Cuánto cuestan las naranjas?", translation: "How much do the oranges cost?",
    words: [["cuánto", "how much"], ["cuestan", "they cost"], ["naranjas", "oranges"]],
    choices: [
      ["¿Dónde están las naranjas?", "This asks where the oranges are."],
      ["¿Cuánto cuestan las naranjas?", "Correct. ¿Cuánto cuestan…? asks what several items cost."],
      ["¿Cuántas naranjas hay?", "This asks how many oranges there are."],
    ],
    practice: "Swap in las manzanas (the apples) and say the whole question aloud.",
    answer: "¿Cuánto cuestan las manzanas?",
  },
  {
    id: "french-cafe", lang: "fr", language: "French", situation: "At a café",
    setup: "A server is waiting for your order. You would like a coffee.",
    line: "Je voudrais un café, s’il vous plaît.", translation: "I would like a coffee, please.",
    words: [["je voudrais", "I would like"], ["un café", "a coffee"], ["s’il vous plaît", "please"]],
    choices: [
      ["Vous voulez un café ?", "This asks the other person whether they want a coffee."],
      ["Où est le café ?", "This asks where the café or coffee is, depending on the context."],
      ["Je voudrais un café, s’il vous plaît.", "Correct. Je voudrais is a polite way to ask for something."],
    ],
    practice: "Order tea instead. Replace un café with un thé and say the line aloud.",
    answer: "Je voudrais un thé, s’il vous plaît.",
  },
];

const card = (href, title, description, caption) =>
  `<a class="product-card" href="${href}"><h3>${title}</h3><p>${description}</p><span>${caption} <span aria-hidden="true">↗</span></span></a>`;

const button = (href, label) => `<a class="button primary" href="${href}">${label}</a>`;

const intro = (title, copy, action = "") => `<header class="product-intro"><h1>${title}</h1><p>${copy}</p>${action}</header>`;

const steps = (items) => `<ol class="product-steps">${items.map(([title, description]) =>
  `<li><h2>${title}</h2><p>${description}</p></li>`).join("")}</ol>`;

function lesson(lesson) {
  return `<article class="lesson-detail" id="${lesson.id}">
<header><p class="lesson-label">${lesson.language}</p><h2>${lesson.situation}</h2><p>${lesson.setup}</p></header>
<div class="lesson-detail-grid">
<section class="practice-panel"><h3>Read the line</h3><p class="sample-phrase" lang="${lesson.lang}">${lesson.line}</p>
<details><summary>Show the translation</summary><p>${lesson.translation}</p></details>
<h3>Break it down</h3>
<div class="word-list">${lesson.words.map(([word, meaning]) =>
    `<details><summary lang="${lesson.lang}">${word}</summary><p>${meaning}</p></details>`).join("")}</div>
</section>
<section class="practice-panel"><h3>Choose what you would say</h3>
<div class="answer-list">${lesson.choices.map(([choice, feedback]) =>
    `<details name="${lesson.id}-answers"><summary lang="${lesson.lang}">${choice}</summary><p>${feedback}</p></details>`).join("")}</div>
<h3>Make it your own</h3><p>${lesson.practice}</p>
<details><summary>Check your version</summary><p lang="${lesson.lang}">${lesson.answer}</p></details></section>
</div></article>`;
}

const faq = [
  ["Where can I get the app?", "Okiri is coming to the App Store. An App Store link will appear on the homepage when it’s available."],
  ["Do I need to know the language already?", "Start with short, everyday phrases in the website demo. In the app, use the meaning of a word or sentence to get back into the conversation when you lose the thread."],
  ["Can I practice speaking here?", "The website lessons give you lines to say aloud and sample answers to check. The app is where you practice with Kiri, Okiri’s AI tutor."],
  ["Does the demo save my words or use my microphone?", "The website demo doesn’t ask for a sign-in and doesn’t save your progress or record audio."],
  ["Which languages can I try on this site?", "The interactive website samples are in Spanish and French. They illustrate the learning experience. App availability details will be shared at launch."],
  ["How do I get in touch?", 'Email <a href="mailto:{{SUPPORT_EMAIL}}">{{SUPPORT_EMAIL}}</a> for help or to share feedback.'],
];

export const productPages = [
  {
    route: "/how-it-works/", title: "How Okiri works", description: "See how Okiri connects real conversations, vocabulary review, and speaking practice.",
    body: intro("Watch it. Understand it. Say it.", "The words you miss in a conversation tell you what to practice next.", button("/demo/", "Try a lesson")) +
      steps([
        ["Start with a situation", "Someone orders coffee, asks for the price of fruit, or tells a story. Watch how the words fit what is happening, even if you only understand part of the clip."],
        ["Look up the word that stopped you", "Tap an unfamiliar word to see what it means in that moment. Try the line again and see how much more of it you can understand."],
        ["Return to the words you saved", "Review the parts of the language you actually ran into. A phrase you first met at a market is easier to recall when you remember who said it and why."],
        ["Use the phrase out loud", "Switch one detail or answer a follow-up. In the app, Kiri gives you a way to practice producing the language yourself."],
      ]) + `<div class="product-grid">${card("/features/", "Explore the features", "Get a closer look at the video feed, vocabulary, and speaking practice.", "View features")}${card("/languages/", "Choose a sample language", "Compare the Spanish market lesson and the French café lesson.", "Browse samples")}</div>`,
  },
  {
    route: "/features/", title: "Okiri features", description: "Explore the Okiri video feed, tap-to-translate vocabulary, and speaking practice with Kiri.",
    body: intro("A feed that gives you something to practice.", "Okiri connects what you watch with the words you review and the conversations you practice.") +
      steps([
        ["Short videos with native speakers", "See and hear language in ordinary situations. Facial expressions, reactions, and the setting give you clues that an isolated vocabulary list can’t."],
        ["Tap a word to keep following", "Get the word’s meaning without leaving the sentence. Save unfamiliar vocabulary to revisit when you’re ready."],
        ["Personal vocabulary review", "Go back to words you’ve already met. Try to remember the meaning, then use the word in a sentence of your own."],
        ["Speaking practice with Kiri", "Practice expressing the idea yourself with an AI tutor. Kiri can help you keep a conversation going, though its feedback can make mistakes."],
      ]) + button("/demo/", "Try the website demo"),
  },
  {
    route: "/languages/", title: "Explore language samples", description: "Try Spanish and French mini-lessons before the Okiri app launches.",
    body: intro("Pick a language to try.", "Explore a short, self-contained sample in Spanish or French. Each one includes a phrase, vocabulary, a comprehension check, and a line to say out loud.") +
      `<div class="product-grid">${card("/demo/#spanish-market", "Spanish", "Ask what the oranges cost at an outdoor market.", "Try the Spanish lesson")}${card("/demo/#french-cafe", "French", "Order a coffee politely at a café.", "Try the French lesson")}</div>
<p class="product-note">These are website samples. The app’s language lineup will be shared at launch.</p>`,
  },
  {
    route: "/demo/", title: "Try an Okiri lesson", description: "Try interactive Spanish and French examples with vocabulary reveals and instant answer feedback.",
    body: intro("Try a conversation.", "Read the line, reveal only the words you need, then see whether you can use the phrase yourself.") +
      '<nav class="lesson-jumps" aria-label="Choose a sample"><a href="#spanish-market">Spanish</a><a href="#french-cafe">French</a></nav>' +
      demoLessons.map(lesson).join("") + '<p class="product-note">These examples run on this page. There’s no account, microphone access, or saved progress.</p>',
  },
  {
    route: "/faq/", title: "Okiri FAQ", description: "Answers about app availability, website samples, speaking practice, and support.",
    body: intro("Questions about Okiri", "Find out what you can try today and how to get help.") +
      `<div class="faq-list">${faq.map(([question, answer]) => `<details><summary>${question}</summary><p>${answer}</p></details>`).join("")}</div>`,
  },
];

export function productHomeSections() {
  return `<section class="home-section" aria-labelledby="samples-title">
<h2 id="samples-title">Try a conversation</h2>
<p>See what you understand, reveal a word when you get stuck, and change the phrase to say something new.</p>
<div class="product-grid">${card("/demo/#spanish-market", "Spanish at the market", "¿Cuánto cuestan las naranjas?", "Try this conversation")}${card("/demo/#french-cafe", "French at a café", "Je voudrais un café, s’il vous plaît.", "Try this conversation")}</div>
</section>
<section class="home-section" aria-labelledby="explore-title">
<h2 id="explore-title">Explore Okiri</h2><div class="product-grid">
${card("/how-it-works/", "How it works", "Follow one phrase from your feed to your next conversation.", "See the method")}
${card("/features/", "What’s in the app", "Explore videos, saved vocabulary, and speaking practice with Kiri.", "View features")}
</div></section>`;
}
