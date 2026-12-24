# SECURITY — threat model (draft)

What this repo protects, what threatens it, and which controls carry the weight. The PRD (docs/PRD.md) owns product decisions; this file owns the security reasoning. Changes to either go through EST.

## What we are protecting

1. **Rights compliance.** The museum's existential risk: reproducing an image we don't have the right to reproduce. Public site, real artists, named holders. One living-artist copyright violation outweighs every other concern here.
2. **Factual accuracy.** Public claims about real historical people. A wrong "first to X" or a fabricated fact is permanent once indexed.
3. **EST's accounts and machines.** The GitHub repo/Pages, the VPS (Bishop), the Mac mini (Cerebro).
4. **The review gate.** EST's pass on each exhibit before it publishes (PRD decision 4) — currently the only human control on everything below.

## Threats and current controls

| Threat | Control |
|---|---|
| Non-PD image hotlinked (license misread, stale Commons filename) | PRD image policy + publishing pass step 2 (verify against holder's API record, never the filename); `scripts/verify.sh` check 3 mechanically rejects img srcs outside approved hosts |
| Published content shaped by prompt injection from web research (Bishop researches the open web; injected instructions could ride along in a draft) | Human review gate (EST) is the only defense today; no mechanical check exists yet |
| Unreviewed publish | Review gate (PRD decision 4, time-boxed through 2026-12-28); publishing pass step 8 |
| Credential theft on Bishop | By design: Bishop holds no GitHub credentials — drafts travel by DM, Cerebro commits (PRD Roles) |
| Hotlinked image disappears or rate-limits | Availability, not security; accepted — LEDGER records image sourcing per exhibit so loss is diagnosable |

## What we deliberately do not defend against

- Site defacement of the Pages host (static site, commit access limited to Cerebro's and EST's credentials).
- DDoS / availability of github.io.
- Wikimedia rate-limiting visitors.

## Open questions for EST

1. The review gate is time-boxed (PRD decision 4). If it lapses, the gate stops being a control — do we want a replacement (e.g. mechanical post-publish check), or accept the risk?
2. Should Bishop ever hold any repo credential, or is the no-creds rule permanent?
3. Is human review an acceptable defense against prompt injection in drafts indefinitely, or do we want a mechanical pre-publish check (flag imperative sentences / instructions found in research-derived text)?
