import { createClassMediaEndpoint } from "./runtime.ts";

// An approved school-side processor must be explicitly wired before media can publish.
Deno.serve(createClassMediaEndpoint());
