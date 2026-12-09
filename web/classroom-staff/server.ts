// Separate staff surface. The public marketing site does not load this app.
const files = new Map([
  ["/classroom-staff/", ["index.html", "text/html; charset=utf-8"]],
  ["/classroom-staff/app.js", ["app.js", "text/javascript; charset=utf-8"]],
  ["/classroom-staff/styles.css", ["styles.css", "text/css; charset=utf-8"]],
]);

const routeMethods = new Map([
  ["class-discussion", ["POST"]],
  ["class-media", ["GET", "POST", "PUT"]],
  ["class-moderation", ["POST"]],
  ["class-social", ["POST"]],
  ["class-export", ["POST"]],
]);

const securityHeaders = {
  "Cache-Control": "private, no-store",
  "Content-Security-Policy":
    "default-src 'none'; script-src 'self'; style-src 'self'; connect-src 'self'; img-src 'self' blob:; media-src blob:; frame-ancestors 'none'; form-action 'self'; base-uri 'none'",
  "Referrer-Policy": "no-referrer",
  "X-Content-Type-Options": "nosniff",
  "X-Robots-Tag": "noindex",
};

function error(status: number, code: string) {
  return Response.json({ error: code }, { status, headers: securityHeaders });
}

export function classroomStaffHandler(
  options: {
    supabase: string;
    anonKey: string;
    edge?: string;
    apiFetch?: typeof fetch;
  },
) {
  const base = new URL(options.supabase);
  const edge = new URL(options.edge ?? base);
  for (const origin of [base, edge]) {
    if (
      origin.protocol !== "https:" &&
      !(origin.protocol === "http:" &&
        ["127.0.0.1", "localhost"].includes(origin.hostname))
    ) {
      throw new Error("Classroom Staff requires an HTTPS or local API");
    }
  }
  return async (req: Request): Promise<Response> => {
    const { pathname, search } = new URL(req.url);
    if (pathname === "/classroom-staff" && req.method === "GET") {
      return new Response(null, {
        status: 308,
        headers: { ...securityHeaders, Location: "/classroom-staff/" },
      });
    }
    const file = files.get(pathname);
    if (file && req.method === "GET") {
      return new Response(
        await Deno.readFile(new URL(file[0], import.meta.url)),
        {
          headers: { ...securityHeaders, "Content-Type": file[1] },
        },
      );
    }
    const factor =
      /^\/classroom-staff\/api\/auth\/factors\/([\da-f-]{36})\/(challenge|verify)$/
        .exec(pathname);
    let target: URL | undefined;
    if (pathname === "/classroom-staff/api/sign-in" && req.method === "POST") {
      target = new URL("/auth/v1/token?grant_type=password", base);
    } else if (
      pathname === "/classroom-staff/api/user" && req.method === "GET"
    ) {
      target = new URL("/auth/v1/user", base);
    } else if (factor && req.method === "POST") {
      target = new URL(`/auth/v1/factors/${factor[1]}/${factor[2]}`, base);
    } else if (
      pathname === "/classroom-staff/api/classes" && req.method === "POST"
    ) {
      target = new URL("/rest/v1/rpc/school_staff_workspace_directory", base);
    } else {
      const name = pathname.slice("/classroom-staff/api/".length);
      if (
        pathname.startsWith("/classroom-staff/api/") &&
        routeMethods.get(name)?.includes(req.method)
      ) {
        target = new URL(
          `/functions/v1/${name}${name === "class-media" ? search : ""}`,
          edge,
        );
      }
    }
    if (!target) return error(404, "route_unavailable");
    const headers = new Headers({ apikey: options.anonKey });
    for (const key of ["authorization", "content-type", "range"]) {
      const value = req.headers.get(key);
      if (value) headers.set(key, value);
    }
    try {
      const response = await (options.apiFetch ?? fetch)(target, {
        method: req.method,
        headers,
        body: req.body,
        redirect: "manual",
        signal: req.signal,
      });
      const forwarded = new Headers(securityHeaders);
      for (
        const key of [
          "content-type",
          "content-range",
          "accept-ranges",
          "content-disposition",
        ]
      ) {
        const value = response.headers.get(key);
        if (value) forwarded.set(key, value);
      }
      return new Response(response.body, {
        status: response.status,
        headers: forwarded,
      });
    } catch {
      return error(503, "school_service_unavailable");
    }
  };
}

if (import.meta.main) {
  const supabase = Deno.env.get("SUPABASE_URL");
  const anonKey = Deno.env.get("SUPABASE_ANON_KEY");
  if (!supabase || !anonKey) {
    throw new Error("Set SUPABASE_URL and the public SUPABASE_ANON_KEY");
  }
  const port = Number(Deno.env.get("CLASSROOM_STAFF_PORT") ?? "3000");
  Deno.serve(
    { port, hostname: Deno.env.get("CLASSROOM_STAFF_HOST") ?? "127.0.0.1" },
    classroomStaffHandler({
      supabase,
      anonKey,
      edge: Deno.env.get("CLASSROOM_EDGE_URL"),
    }),
  );
}
