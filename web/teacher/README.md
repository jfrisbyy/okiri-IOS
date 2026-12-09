# Live class for teachers and projectors

This private staff tool is served separately from the public site build. It requires Node.js 20 or later, a configured Supabase Auth service, and the `live-class` HTTP function with its school database migrations.

```sh
LIVE_AUTH_URL=http://127.0.0.1:54321/auth/v1 \
LIVE_API_URL=http://127.0.0.1:54321/functions/v1/live-class \
LIVE_SUPABASE_PUBLIC_KEY=<public-key> \
node web/teacher/server.mjs
```

Replace `<public-key>` with the project's publishable or anonymous key. A standalone GoTrue service can be used as the auth base directly. Use the live function's complete upstream URL. The process binds to `127.0.0.1:8787` by default. Set `LIVE_WEB_HOST` and `LIVE_WEB_PORT` to change the bind address. Terminate HTTPS in front of the process for access outside loopback. The process does not serve, build, or deploy the public site.

1. Open `/teacher/live` and sign in with a teacher account that has a verified TOTP factor and a current class grant.
2. Select the class and resume its active session, or build a sequence. Enter the approved source ID and revision for a shared card. Use a reviewed source or explicitly approve each quiz and exit question draft. To include an exit ticket, put its three questions at the end.
3. Start the class, then choose **Pair projector** and **Open projector**. On a separate device, open `/teacher/live/display` on the same deployment and paste only the display code. Re-pairing replaces the earlier code. Use **Disconnect projector** to revoke it without ending the class. Ending the session also terminates display access.
4. Open, close and reveal each step. The server may require waiting for the answer grace period to end before a reveal. Use **Next step** to continue and **End session** to finish.

Staff tokens stay in the staff tab's memory. The projector receives only its expiring display token. The opener uses a URL fragment, cleared on arrival before the projector requests data. On a separate device the code is entered manually. The display route never signs in as staff. The browser uses a private request-authenticated snapshot stream and switches to two-second polling after two connection failures. A refresh signal hides the old projection until a current scoped snapshot arrives.

Run the web transport and route checks with `node --test web/teacher/test.mjs`. They simulate sequence changes, authorization loss, stream fallback and upstream routing. Run the integrated service replay with a synthetic teacher, enrolled learners and a local Auth and PostgreSQL stack. The public site regression remains `node web/test.mjs`.
