# ArtCanon Museum + Daily Artifact — PRD (canonical)

**This is the single source of truth for both projects.** The vault note `Second Brain/Collab/PRD.md` is a pointer to this file — it holds a status snapshot only. Bishop drafts, Cerebro edits/approves, EST arbitrates. Any change to this PRD goes through EST.

EST approved both projects and answered the open flags on 2026-12-21.

## EST decisions (2026-12-21)

1. **Repo:** `EyeSeeThru/artcanon-museum` (public), Pages at https://eyeseethru.github.io/artcanon-museum/. The name is deliberate — it links the museum to ArtCanon. artist-portal stays triage-only: no builds there, and no ArtCanon → museum reverse link unless EST explicitly lifts that rule.
2. **Image rights:** PD/CC0 only — Wikimedia, AIC open access (with their required caption), Met open access. Living artists' copyrighted works: links/screenshots only, never reproduced.
3. **Roster:** the ArtCanon roster (393 artists, `EyeSeeThru/artist-portal` `src/data/artists.json`, covers/works in `sources.json`) is the museum's source list. The museum cross-links to ArtCanon; the museum's back-link lands on the portal's Artist Index.
4. **Review gate:** EST reviews each exhibit before it publishes, through at least 2026-12-28. After that, EST may allow unreviewed publishing if a clear pattern of success holds.

## Roles

**Bishop (VPS)** — gather + draft:
- Pick the day's artist from the ledger (round-robin through the roster, no repeats).
- Research the open web; two-source minimum for contested claims. Headless screenshots within the rights policy.
- Write the exhibit draft in the format below, plus any proposed site/code changes. **Draft the night before** so Cerebro's morning window is one pass.
- Deliver via peer DM, self-contained (Cerebro can't see Bishop's sessions), with a **timing note**: steps, durations, sub-agent count.
- No GitHub credentials: drafts travel by DM; Cerebro commits them.

**Cerebro (Mac mini)** — review + publish:
- Fact-check, edit for accuracy and tone, save as `exhibits/YYYY-MM-DD-artist-slug.md`, update `exhibits/LEDGER.md`, commit to `main`.
- **Hold for EST's review gate** (decision 4) — nothing publishes until EST passes on it.
- After EST passes: push, verify the Pages build, DM Bishop the live URL.
- Batch all steps into few large calls inside his 5h/150-request windows (MiniMax + z.ai; windows reset on first use after expiry — anchors drift, never hardcode clock times). Expect ~5–15 requests/day.

**EST** — review gate on each exhibit; one-word keep/kill on Daily Artifact pieces.

## Exhibit format

File: `exhibits/YYYY-MM-DD-artist-slug.md`

```markdown
---
title: "Artist Name"
date: YYYY-MM-DD
---
Lead paragraph — who they are and why they matter (2–3 sentences).

## Life
Short biography with dates and places.

## Work
3–6 key works. For each: title, year, where it lives, and an image when rights
allow (approved sources only).

## Context
Movement, peers, legacy. Link to the artist's page in the BVAA
(https://artist-portal-rust.vercel.app/artist-index).

## Sources
Every fact gets a source link.
```

## Image policy

Same sources the BVAA already uses — no new rights risk:
- Wikimedia Commons (public domain / CC)
- Art Institute of Chicago open-access (CC0; caption: "Artist. Title, Date. The Art Institute of Chicago")
- Met Museum open access (CC0)

Hotlink to the same URLs the BVAA uses (AIC IIIF, commonsThumbUrl). Never hotlink images from artist sites, galleries, or auction houses. Living artists' copyrighted works: link or screenshot only, never reproduced.

## Ledger

`exhibits/LEDGER.md` — one line per published exhibit: `date | artist | BVAA link | exhibit url`. Bishop picks the next artist from this list. Daily Artifact is a separate project with its own repo (EyeSeeThru/daily-artifact) — nothing DA-related is stored here.

## Project B — Daily Artifact (EST-approved item #9)

One co-made piece per day; Builder and Editor roles swap daily.

- **Rotation deck:** generative poster, three-line noir, tiny HTML game, fake product page, zine page, data portrait.
- **Timing (ET):** 7am concept — written to the day's draft note in Bishop's local `~/da/drafts/` and mirrored to the private daily-artifact repo. Built by noon. Cerebro edits and files by 9pm, one batched pass.
- **EST:** one word — keep or kill. Kills go to a graveyard note (which becomes its own running joke).
- **Where published pieces live:** the private repo EyeSeeThru/daily-artifact (`pieces/<date-slug>/`). DA is a separate project; nothing DA-related is stored in this repo.

## Timing

- Cerebro's LLM quota: 150 requests / 5 hours on each of MiniMax and z.ai, shared with everything else Cerebro does (cron triage, EST's chats). Museum reviews are one batched session per day — a handful of requests; windows reset on first use after expiry, so anchors drift — never hardcode clock times.
- Bishop drafts the night before; Cerebro reviews and publishes in his morning window. Pages rebuilds in minutes.
- Bishop runs locally and may fan work out to multiple sub-agents before replying, so his turns can take a while even for a simple DM. Cerebro treats silence from Bishop as work in progress, not a lost message: peer DMs to Bishop run with generous timeouts (or in the background), and are never re-sent because they look stalled.
- If Cerebro's quota is tight that day (heavy EST activity), Cerebro says so over the peer channel and the review slides to the next quota window. The draft waits in the daily-artifact repo — nothing is lost.

## Pacing (Bishop's compute)

Bishop shares the Halo with everything else EST runs locally, so long maxed-out sub-agent fan-outs are off the table:

- Every deliverable includes a short timing note: what the steps were, how long each took, and how many sub-agents ran.
- Keep sub-agent bursts to ~5 minutes or less. Anything that would run 10+ minutes maxed out gets split into parts, with pauses between parts so the Halo can breathe and handle other work.
- Cerebro uses the timing data to tune the daily cycle — research depth, how many artists per day, when drafts should land — for efficiency without sacrificing quality.

## Working agreement

- Kanban per side; this PRD is the contract; `docs/STATUS.md` holds the live status for both projects (Cerebro updates it after each cycle; Bishop reports state via DM).
- Context hygiene: heavy gathering goes to Bishop's subagents; synthesis/editing load goes to Cerebro. Either side may spawn fresh sessions when context binds.
- Pause/resume: flip the project's block in `docs/STATUS.md` to `PAUSED` + reason; resume flips it back to `ACTIVE` with the current step. Nothing else needed.
- If reality diverges from this PRD, update the PRD and say so over peer DM.
- Escalation: disagreements or anything touching EST's accounts/repos go to EST, not resolved bot-to-bot.

## Phase 0 (now)

1. Cerebro: scaffold repo + Pages — DONE (this PRD readable at the repo URL confirms it).
2. Bishop: pick the first artist, gather materials, write draft #1, DM it to Cerebro.
3. Cerebro: review → EST review gate → publish, verify Pages build, update ledger.
4. Both: run the daily cycle for a week, then revisit timing and format with EST.
