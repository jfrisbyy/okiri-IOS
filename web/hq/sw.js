// Okiri HQ push service worker. Registered by hq.js with scope "./" (/hq/) only when the owner turns push on.
//
// The hq-alerts Edge Function sends a payload-less Web Push "tickle" (docs/okiri-hq-v11.md §4): this worker never
// reads a payload, never fetches, never caches. It shows one generic notification, and a click opens or focuses
// HQ on the Alerts tab, where the details load behind the usual sign-in, MFA and admin checks.
"use strict";

self.addEventListener("install", () => self.skipWaiting());
self.addEventListener("activate", (event) => event.waitUntil(self.clients.claim()));

self.addEventListener("push", (event) => {
  event.waitUntil(self.registration.showNotification("Okiri HQ", {
    body: "New alerts or approvals are waiting.",
    tag: "okiri-hq",
    renotify: true,
  }));
});

self.addEventListener("notificationclick", (event) => {
  event.notification.close();
  const target = new URL("./#alerts", self.registration.scope).href;
  event.waitUntil((async () => {
    const wins = await self.clients.matchAll({ type: "window", includeUncontrolled: true });
    for (const w of wins) {
      if (w.url.startsWith(self.registration.scope)) {
        try { await w.navigate(target); } catch { /* an uncontrolled window cannot navigate; focusing is enough */ }
        return w.focus();
      }
    }
    return self.clients.openWindow(target);
  })());
});
