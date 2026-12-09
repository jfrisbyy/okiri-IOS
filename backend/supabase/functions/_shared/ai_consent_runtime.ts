import type { AiConsentPort } from "./ai_consent.ts";
import { adminClient } from "./runtime.ts";

/** The key proxies' dependencies plus the consent lookup (`aiConsentGate` reads `aiConsent`). */
export function withAiConsent<T extends { secret(name: string): string | undefined }>(deps: T): T & AiConsentPort {
  const db = adminClient();
  return {
    ...deps,
    async aiConsent(userId: string, minVersion: number): Promise<boolean> {
      const { data, error } = await db.from("user_consents").select("version")
        .eq("user_id", userId).eq("kind", "third_party_ai").is("withdrawn_at", null).gte("version", minVersion).limit(1);
      if (error) throw new Error(error.message);
      return (data ?? []).length > 0;
    },
  };
}
