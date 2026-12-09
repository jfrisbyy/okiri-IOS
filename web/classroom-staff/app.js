const byId = (id) => document.getElementById(id);
const base = new URL("./api/", document.baseURI);
const objects = new Set();
let token;
let factorId;
let grants = [];
let selected;
let scopeController = new AbortController();
let postCursor;
let draft;
let uploadController;

function status(message) {
  byId("status").textContent = message;
}

function element(tag, content, className) {
  const node = document.createElement(tag);
  if (content) node.textContent = content;
  if (className) node.className = className;
  return node;
}

function messageFor(error) {
  if (error.name === "AbortError") return "";
  const descriptions = {
    sign_in_required: "Sign in again to continue.",
    record_unavailable: "This record is no longer available.",
    class_not_found: "The class is no longer available.",
    teacher_required: "This action requires a current staff grant.",
    school_service_unavailable: "The school service is unavailable. Try again.",
    thread_locked: "This discussion is locked.",
    grant_replaced: "Your class access changed. Sign in again to refresh your class grants.",
    invalid_request: "The service could not use these inputs.",
  };
  return descriptions[error.message] ?? "The action could not be completed. Check your class access and try again.";
}

async function api(op, options = {}) {
  const { body, method = "POST", signal, type = "application/json", raw = false } = options;
  const mine = token;
  const res = await fetch(new URL(op, base), {
    method,
    signal,
    redirect: "error",
    headers: {
      ...(mine ? { Authorization: `Bearer ${mine}` } : {}),
      ...(body !== undefined ? { "Content-Type": type } : {}),
    },
    body: body === undefined ? undefined : type === "application/json" ? JSON.stringify(body) : body,
  });
  if (!res.ok) {
    const details = await res.json().catch(() => ({}));
    throw new Error(details.error ?? details.status ?? details.error_code ?? "request_failed");
  }
  if (raw) {
    signal?.throwIfAborted();
    return res;
  }
  const value = await res.json();
  signal?.throwIfAborted();
  return value;
}

function scoped(route, action, fields = {}, context = {}) {
  const grant = context.grant ?? selected;
  if (!grant) throw new Error("class_not_found");
  return api(route, {
    body: {
      v: 1, classId: grant.class_id, action,
      ...(route === "class-social" ? { grantId: grant.grant_id } : {}),
      ...(route === "class-discussion" ? { expectedGrantId: grant.grant_id } : {}),
      ...fields,
    },
    signal: context.signal ?? scopeController.signal,
    raw: context.raw,
  });
}

function button(title, run) {
  const button = element("button", title);
  button.type = "button";
  button.addEventListener("click", () => withStatus(button, run));
  return button;
}

async function withStatus(control, run) {
  control.disabled = true;
  status("");
  try {
    await run();
  } catch (error) {
    const message = messageFor(error);
    if (message) status(message);
  } finally {
    control.disabled = false;
  }
}

function onSubmit(id, run) {
  byId(id).addEventListener("submit", (event) => {
    event.preventDefault();
    const form = event.currentTarget;
    const fields = new FormData(form);
    void withStatus(form.querySelector("button[type=submit],button:not([type])"), () => run(fields, form));
  });
}

function selectOption(label, value) {
  const option = element("option", label);
  option.value = value;
  return option;
}

function revokeObjects() {
  for (const object of objects) URL.revokeObjectURL(object);
  objects.clear();
}

function clearClass() {
  scopeController.abort();
  scopeController = new AbortController();
  uploadController?.abort();
  draft = undefined;
  byId("discard-upload").hidden = true;
  byId("video-captions").hidden = true;
  postCursor = undefined;
  revokeObjects();
  for (const id of ["posts", "review-list", "polls", "threads"]) byId(id).replaceChildren();
  for (const id of ["compose", "message", "poll", "export"]) byId(id).reset();
  byId("class-area").hidden = true;
}

async function loadDirectory() {
  grants = await api("classes", { body: {} });
  byId("classes").replaceChildren(
    selectOption("Choose a class", ""),
    ...grants.map((row) => selectOption(`${row.class_name} · ${row.target_language}`, row.grant_id)),
  );
  byId("auth").hidden = true;
  byId("workspace").hidden = false;
  byId("logout").hidden = false;
  status(grants.length ? "Select a class." : "Your account has no current staff classes.");
}

onSubmit("login", async (fields, form) => {
  const signed = await api("sign-in", { body: { email: fields.get("email"), password: fields.get("password") } });
  form.reset();
  token = signed.access_token;
  const user = await api("user", { method: "GET" });
  factorId = user.factors?.find((factor) => factor.factor_type === "totp" && factor.status === "verified")?.id;
  byId("logout").hidden = false;
  if (!factorId) {
    token = undefined;
    status("Your school account needs an enrolled authenticator before you can open staff classes.");
    return;
  }
  byId("login").hidden = true;
  byId("mfa").hidden = false;
  byId("mfa").querySelector("input").focus();
  status("Enter the code from your authenticator.");
});

onSubmit("mfa", async (fields, form) => {
  const path = `auth/factors/${factorId}/`;
  const challenge = await api(path + "challenge", { body: {} });
  const verified = await api(path + "verify", { body: { challenge_id: challenge.id, code: fields.get("code") } });
  token = verified.access_token;
  form.reset();
  await loadDirectory();
});

byId("logout").addEventListener("click", () => {
  token = undefined;
  factorId = undefined;
  grants = [];
  selected = undefined;
  clearClass();
  byId("workspace").hidden = true;
  byId("auth").hidden = false;
  byId("mfa").hidden = true;
  byId("login").hidden = false;
  byId("logout").hidden = true;
  status("Signed out.");
});

byId("classes").addEventListener("change", () => {
  clearClass();
  selected = grants.find((grant) => grant.grant_id === byId("classes").value);
  if (!selected) return;
  byId("class-area").hidden = false;
  void withStatus(byId("classes"), () => show("discussion"));
});

async function show(view) {
  for (const tab of document.querySelectorAll("[data-view]")) {
    if (tab.dataset.view === view) tab.setAttribute("aria-current", "page");
    else tab.removeAttribute("aria-current");
  }
  for (const pane of document.querySelectorAll(".pane")) pane.hidden = pane.id !== view;
  if (view === "discussion" || view === "settings") await loadPosts();
  if (view === "review") await loadReview();
  if (view === "social") await loadSocial();
}

for (const tab of document.querySelectorAll("[data-view]")) {
  tab.addEventListener("click", () => withStatus(tab, () => show(tab.dataset.view)));
}

function mediaQuery(post, variant) {
  return new URLSearchParams({
    classId: selected.class_id, threadId: post.threadId, mediaId: post.media.id, ...(variant ? { variant } : {}),
  });
}

async function attachMedia(article, post) {
  const signal = scopeController.signal;
  const kind = post.media.kind;
  const response = await api(`class-media?${mediaQuery(post, kind === "video" ? "playback" : "display")}`, { method: "GET", signal, raw: true });
  const blob = await response.blob();
  signal.throwIfAborted();
  const url = URL.createObjectURL(blob);
  objects.add(url);
  const player = element(kind === "video" ? "video" : "img");
  if (kind === "video") player.controls = true;
  const description = post.description ?? post.media.description ?? post.text ?? "Classroom attachment";
  if (kind === "photo") player.alt = description;
  else player.setAttribute("aria-label", description);
  player.src = url;
  article.append(player);
  if (kind === "video") {
    try {
      const captions = await api(`class-media?${mediaQuery(post, "captions")}`, { method: "GET", signal, raw: true });
      const track = element("track");
      track.kind = "captions";
      track.srclang = selected.target_language;
      track.label = "Classroom captions";
      track.src = URL.createObjectURL(await captions.blob());
      objects.add(track.src);
      if (signal.aborted) URL.revokeObjectURL(track.src);
      else player.append(track);
    } catch {
      // Captions are a separately authorized variant and may be unavailable.
    }
  }
}

function postCard(post) {
  const article = element("article", null, post.parentId ? "reply" : "");
  const identity = post.authorDisplayName ?? post.authorName ?? (post.authorRole === "teacher" ? "Class staff" : "Class member");
  article.append(element("strong", identity), element("p", [post.kind, post.pinned ? "Pinned" : "", post.state].filter(Boolean).join(" · "), "meta"));
  if (post.text) article.append(element("p", post.text));
  const actions = element("div", null, "actions");
  if (post.media) actions.append(button("Open attachment", () => attachMedia(article, post)));
  if (post.state === "published") {
    if (post.kind === "announcement") actions.append(button(post.pinned ? "Unpin" : "Pin", async () => {
      await scoped("class-discussion", "pin", { postId: post.id, pinned: !post.pinned });
      await loadPosts();
    }));
    if (!post.parentId) actions.append(button(post.locked ? "Unlock replies" : "Lock replies", async () => {
      await scoped("class-discussion", "lock", { postId: post.id, locked: !post.locked });
      await loadPosts();
    }));
  }
  actions.append(button("Remove", async () => {
    if (!window.confirm("Remove this post from the class?")) return;
    await scoped("class-moderation", "remove", { postId: post.id, reason: "violates_class_rules" });
    await (byId("review").hidden ? loadPosts() : loadReview());
  }));
  article.append(actions);
  return article;
}

async function loadPosts(append = false) {
  const data = await scoped("class-discussion", "list", append && postCursor ? { cursor: postCursor } : {});
  const posts = byId("posts");
  if (!append) {
    posts.replaceChildren();
    revokeObjects();
  }
  if (!data.posts.length && !append) posts.append(element("p", "There are no published class posts yet."));
  for (const post of data.posts) posts.append(postCard(post));
  for (const post of append ? [] : data.ownPosts ?? []) {
    if (post.state !== "published") posts.append(postCard(post));
  }
  postCursor = data.nextCursor;
  byId("more").hidden = !postCursor;
  const form = byId("controls");
  const policy = data.policy;
  if (policy) {
    form.elements.studentPosting.value = policy.studentPosting;
    form.elements.closedRead.value = policy.closedRead;
    for (const key of ["text", "photo", "video"]) form.elements[key].checked = policy.allowedMedia[key];
    for (const key of ["comments", "studentsMayStart", "closed", "hideRepliesUntilResponse", "showStudentReactionCounts"]) {
      form.elements[key].checked = Boolean(policy[key]);
    }
    form.elements.slowModeSeconds.value = policy.slowModeSeconds ?? 0;
  }
}

byId("more").addEventListener("click", () => withStatus(byId("more"), () => loadPosts(true)));
byId("refresh-posts").addEventListener("click", () => withStatus(byId("refresh-posts"), () => loadPosts()));

onSubmit("controls", async (fields) => {
  const checked = (name) => fields.has(name);
  await scoped("class-discussion", "controls", { policy: {
    studentPosting: fields.get("studentPosting"),
    allowedMedia: { text: checked("text"), photo: checked("photo"), video: checked("video") },
    comments: checked("comments"), studentsMayStart: checked("studentsMayStart"), closed: checked("closed"),
    closedRead: fields.get("closedRead"),
    hideRepliesUntilResponse: checked("hideRepliesUntilResponse"),
    showStudentReactionCounts: checked("showStudentReactionCounts"),
    slowModeSeconds: Number(fields.get("slowModeSeconds")),
  } });
  await loadPosts();
  status("Class controls saved.");
});

async function loadReview() {
  const [posts, media] = await Promise.all([
    scoped("class-moderation", "queue"),
    scoped("class-media", "queue"),
  ]);
  const list = byId("review-list");
  list.replaceChildren();
  const queue = posts.result ?? [];
  for (const item of Array.isArray(queue) ? queue : queue.items ?? []) {
    const post = item.post ?? item;
    const card = postCard(post);
    card.append(button("Approve post", async () => {
      await scoped("class-moderation", "approve", { postId: post.id, reason: "consistent_with_class_rules" });
      await loadReview();
    }));
    list.append(card);
  }
  for (const row of media.items ?? []) {
    const card = element("article");
    card.append(element("strong", "Scanned attachment awaiting approval"), element("p", row.description));
    card.append(button("Approve attachment", async () => {
      await scoped("class-media", "approve", { threadId: row.threadId, mediaId: row.mediaId });
      await loadReview();
    }));
    list.append(card);
  }
  if (!list.children.length) list.append(element("p", "There are no items awaiting review."));
}

byId("cancel-upload").addEventListener("click", () => {
  uploadController?.abort();
  status("Upload interrupted. Submit again to retry the same draft.");
});

byId("discard-upload").addEventListener("click", () => withStatus(byId("discard-upload"), async () => {
  if (!draft?.mediaId) return;
  const current = draft;
  uploadController?.abort();
  await scoped("class-media", "cancel", { threadId: current.id, mediaId: current.mediaId });
  if (draft === current) {
    draft = undefined;
    byId("discard-upload").hidden = true;
    byId("compose").elements.media.value = "";
    byId("video-captions").hidden = true;
  }
  status("Draft attachment discarded.");
}));

byId("compose").elements.media.addEventListener("change", (event) => {
  byId("video-captions").hidden = event.target.files[0]?.type !== "video/mp4";
});

onSubmit("compose", async (fields, form) => {
  const grant = selected;
  const classSignal = scopeController.signal;
  const file = fields.get("media");
  const hasFile = file instanceof File && file.size > 0;
  const kind = String(fields.get("kind"));
  const text = String(fields.get("text"));
  const description = String(fields.get("description")).trim();
  if (hasFile && (kind !== "prompt" || !description)) {
    status("Use a discussion prompt and add a description for a photo or video.");
    return;
  }
  const type = hasFile ? file.type : "";
  if (hasFile && !["image/png", "video/mp4"].includes(type)) {
    status("Select a PNG photo or MP4 video.");
    return;
  }
  const mediaKind = type === "image/png" ? "photo" : "video";
  const caption = String(fields.get("caption") ?? "").trim();
  const captionEndMs = Math.round(Number(fields.get("captionEnd")) * 1000);
  if (hasFile && mediaKind === "video" && (!caption || captionEndMs <= 0 || captionEndMs > 30_000)) {
    status("Add a caption and its end time for the recorded video.");
    return;
  }
  const captions = hasFile && mediaKind === "video" ? [{ startMs: 0, endMs: captionEndMs, text: caption }] : [];
  const signature = JSON.stringify([grant.grant_id, kind, text, description, file?.name, file?.size, file?.lastModified, captions]);
  if (draft?.signature !== signature) draft = { signature, operationId: crypto.randomUUID() };
  const current = draft;
  const controller = new AbortController();
  uploadController = controller;
  const signal = AbortSignal.any([classSignal, controller.signal]);
  const context = { grant, signal };
  byId("cancel-upload").hidden = !hasFile;
  try {
    if (!current.id) {
      const composed = await scoped("class-discussion", "compose", {
        kind, text, operationId: current.operationId, ...(hasFile ? { reserveMedia: mediaKind, description } : {}),
      }, context);
      current.id = composed.post.id;
    }
    if (hasFile && !current.finalized) {
      const mediaScope = { threadId: current.id };
      if (!current.mediaId) {
        const reserved = await scoped("class-media", "reserve", {
          ...mediaScope,
          input: {
            kind: mediaKind, draftId: current.id, operationId: current.operationId, contentType: type,
            byteLength: file.size, description, captions,
          },
        }, context);
        current.mediaId = reserved.mediaId;
        byId("discard-upload").hidden = false;
      }
      if (!current.uploaded) {
        status("Uploading private attachment…");
        const query = new URLSearchParams({ classId: grant.class_id, threadId: current.id, mediaId: current.mediaId });
        await api(`class-media?${query}`, { method: "PUT", type, body: file, signal });
        current.uploaded = true;
      }
      status("Checking attachment…");
      const finalized = await scoped("class-media", "finalize", { ...mediaScope, mediaId: current.mediaId }, context);
      if (!["published", "ready"].includes(finalized.status)) {
        status("Attachment is held. Retry after the required scan or approval.");
        return;
      }
      current.finalized = true;
    }
    const result = await scoped("class-discussion", "submit", {
      draftId: current.id, ...(current.mediaId ? { mediaId: current.mediaId } : {}),
    }, context);
    draft = undefined;
    byId("discard-upload").hidden = true;
    form.reset();
    byId("video-captions").hidden = true;
    await loadPosts();
    status(result.post?.state === "held" ? "Post held for review." : "Post submitted.");
  } finally {
    if (uploadController === controller) {
      byId("cancel-upload").hidden = true;
      uploadController = undefined;
    }
  }
});

async function loadSocial() {
  const context = { grant: selected, signal: scopeController.signal };
  const settings = await scoped("class-social", "settings", {}, context);
  const [polls, recipients, threads] = await Promise.all([
    settings.pollsAllowed ? scoped("class-social", "listPolls", {}, context) : { polls: [] },
    settings.messagingEnabled ? scoped("class-social", "recipients", {}, context) : { recipients: [] },
    settings.messagingEnabled ? scoped("class-social", "listThreads", {}, context) : { threads: [] },
  ]);
  context.signal.throwIfAborted();
  byId("poll").hidden = !settings.pollsAllowed;
  const controls = byId("social-controls");
  controls.elements.messaging.checked = settings.messagingEnabled;
  controls.elements.messaging.disabled = settings.canEnableMessaging === false;
  controls.elements.sharesMode.value = settings.sharesMode;
  byId("polls").replaceChildren(...polls.polls.map((poll) =>
    element("p", `${poll.question} · ${poll.closed ? "Closed" : "Open"} · ${poll.options.map((option) => `${option.label} (${option.votes ?? "—"})`).join(", ")}`)
  ));
  const labels = new Map(recipients.recipients.map((person) => [person.id, person.label]));
  byId("message").elements.student.replaceChildren(
    ...recipients.recipients.map((person) => selectOption(person.label, person.id)),
  );
  byId("message").hidden = !settings.messagingEnabled || !recipients.recipients.length;
  byId("threads").replaceChildren(...threads.threads.map((thread) => {
    const card = element("article");
    card.append(element("strong", labels.get(thread.studentId) ?? "Student conversation"));
    card.append(button("Read messages", async () => {
      const result = await scoped("class-social", "listMessages", { threadId: thread.id });
      card.querySelector(".messages")?.remove();
      const area = element("div", null, "messages");
      for (const message of result.messages) {
        const line = element("div");
        line.append(element("p", `${message.fromStaff ? "Staff" : "Student"} · ${message.text ?? ""}`));
        line.append(button("Report message", async () => {
          await scoped("class-social", "reportMessage", { messageId: message.id });
          status("Message reported.");
        }));
        area.append(line);
      }
      const form = element("form");
      const label = element("label", "Reply");
      const input = element("textarea");
      input.required = true;
      label.append(input);
      const submit = element("button", "Send reply");
      form.append(label, submit);
      let pending;
      form.addEventListener("submit", (event) => {
        event.preventDefault();
        if (pending?.text !== input.value) pending = { id: crypto.randomUUID(), text: input.value };
        void withStatus(submit, async () => {
          await scoped("class-social", "reply", { ...pending, threadId: thread.id });
          await loadSocial();
          status("Reply submitted.");
        });
      });
      area.append(form);
      card.append(area);
    }));
    return card;
  }));
}

onSubmit("social-controls", async (fields) => {
  await scoped("class-social", "configure", { messagingEnabled: fields.has("messaging"), sharesMode: fields.get("sharesMode") });
  await loadSocial();
  status("Social controls saved.");
});

onSubmit("poll", async (fields, form) => {
  const result = await scoped("class-social", "createPoll", {
    id: crypto.randomUUID(), question: fields.get("question"),
    options: fields.getAll("option").filter((option) => option.trim()).map((label) => ({ id: crypto.randomUUID(), label })),
    closesAt: new Date(fields.get("closesAt")).toISOString(),
  });
  form.reset();
  await loadSocial();
  status(result.state === "published" ? "Poll opened." : result.state === "declined" ? "Poll declined." : "Poll held for review.");
});

onSubmit("message", async (fields, form) => {
  const result = await scoped("class-social", "startThread", { id: crypto.randomUUID(), studentId: fields.get("student"), text: fields.get("text") });
  form.reset();
  await loadSocial();
  status(result.state === "held" ? "Message held for review." : result.state === "queued" ? "Message queued for school hours." : "Conversation submitted.");
});

onSubmit("export", async (fields) => {
  const incidentId = fields.get("incident").trim();
  const format = incidentId ? "discussion_zip" : String(fields.get("format"));
  const start = new Date(fields.get("from")).toISOString();
  const through = new Date(fields.get("through"));
  through.setUTCDate(through.getUTCDate() + 1);
  const requested = await scoped("class-export", "request", {
    requestId: crypto.randomUUID(), format, mode: incidentId ? "incident" : format === "discussion_zip" ? "school_admin" : "teacher",
    scope: incidentId ? { kind: "incident", incidentId } : { kind: "class" },
    window: { start, end: through.toISOString() }, includeMedia: false,
  });
  const jobId = requested.id;
  const job = await scoped("class-export", "generate", { jobId });
  if (job.state !== "ready") {
    status("The export is not ready for delivery.");
    return;
  }
  const signal = scopeController.signal;
  const response = await scoped("class-export", "download", { jobId }, { signal, raw: true });
  const blob = await response.blob();
  signal.throwIfAborted();
  const url = URL.createObjectURL(blob);
  const link = element("a");
  link.href = url;
  link.download = format === "progress_csv" ? "class-progress.csv" : "class-records.zip";
  link.click();
  setTimeout(() => URL.revokeObjectURL(url), 1000);
  status("Export downloaded.");
});
