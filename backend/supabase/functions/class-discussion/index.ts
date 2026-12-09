import { createDiscussionEndpoint } from "./runtime.ts";

const endpoint = createDiscussionEndpoint();

Deno.serve(endpoint);
