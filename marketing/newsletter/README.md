# Okiri daily phrase newsletter

One email a day per language list, built from the site pages that passed the gate that day.

```
newsletter/
  cli.mjs              build | send (dry-run by default; --live sends)
  lib/issue.mjs        the issue from published pages: phrase of the day, story, game, one more page
  lib/template.mjs     HTML (email-safe tables, inline styles) + plain text, Okiri look, compliant footer
  lib/compliance.mjs   the checklist in COMPLIANCE.md; required items block the send
  lib/provider.mjs     DryRunProvider (default), ButtondownProvider, BeehiivProvider: subscribe() and send()
  test/                node --test newsletter/test/*.test.mjs
```

- Constants: `config/pipeline.json` → `newsletter`. Contract: `contracts/newsletter-issue.schema.json`.
- State: `state/newsletter/issues.jsonl` (sent issues; one per list per day). Outputs: `out/newsletter/<lang>/`.
- Skill: `.claude/skills/social-newsletter/SKILL.md`.
