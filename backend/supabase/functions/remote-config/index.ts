// remote-config — FE-19: the server-held remote config, kill switches and the YouTube store mode, for every app at
// launch (signed in or not; the public project key is enough). See _shared/remote_config.ts; rows in `remote_config`
// (migration 0032). Nothing about the caller is read or kept.
import { handleRemoteConfig } from "../_shared/remote_config.ts";
import { remoteConfigDeps } from "../_shared/remote_config_store.ts";

Deno.serve((req) => handleRemoteConfig(req, remoteConfigDeps()));
