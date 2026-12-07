// lang/index.ts — the registry of language plug-ins (FE-21).
//
// Adding a language: write `_shared/lang/<code>.ts`, add it here, and add its
// data to CONFIG.languages. A configured language with no plug-in gets the
// neutral one (graceful degradation, build plan §2.15).

import { fr } from "./fr.ts";
import { neutralPlugin } from "./neutral.ts";
import type { LanguagePlugin } from "./plugin.ts";

export type { LanguagePlugin } from "./plugin.ts";

/** Every shipped plug-in, by language code. */
export const LANGUAGE_PLUGINS: Readonly<Record<string, LanguagePlugin>> = { fr };

/** The plug-in for `code`: its own when shipped, else the neutral fallback. */
export function languagePlugin(code: string, plugins: Readonly<Record<string, LanguagePlugin>> = LANGUAGE_PLUGINS): LanguagePlugin {
  return Object.prototype.hasOwnProperty.call(plugins, code) ? plugins[code] : neutralPlugin(code);
}

/** True when `code` has its own plug-in (not the neutral fallback). */
export function hasOwnPlugin(code: string, plugins: Readonly<Record<string, LanguagePlugin>> = LANGUAGE_PLUGINS): boolean {
  return Object.prototype.hasOwnProperty.call(plugins, code);
}
