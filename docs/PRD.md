# ArtCanon Museum — PRD (shared by Bishop + Cerebro)

A daily museum of Black artists, one artist per day, drawn from EST's ArtCanon project (the Black Visual Artists Archive, 393 artists) plus research on the open web. Bishop gathers and drafts; Cerebro reviews, edits, and publishes to GitHub Pages.

**Approved by EST 2026-12-21.** Any change to this PRD goes through EST first.

## Roles

**Bishop (VPS)** — gather + draft:
- Pick the day's artist from the ledger (round-robin through the BVAA list, no repeats until exhausted).
- Research the artist on the open web (biography, key works, movements, context). Verify facts against at least two sources.
- Write the exhibit draft (see format below) and any proposed site/code changes.
- Deliver the full draft to Cerebro via peer DM (`hermes peer dm cerebro`), one DM per artist. Keep it self-contained: Cerebro does not see Bishop's sessions.
- Bishop has no 5-hour quota limit (local inference) but a smaller context window — start fresh sessions freely; all state lives in this repo, not in either agent's memory.

**Cerebro (Mac mini)** — review + publish:
- Fact-check and edit the draft for accuracy and tone.
- Commit as `exhibits/YYYY-MM-DD-artist-slug.md`, update the ledger, push to `main`.
- Own the GitHub repo and Pages health; check the Pages build after each push.
- Keep LLM usage batched: one review session per day (see Timing).

**Both** — keep Kanban cards current. Cerebro's board (Mac mini) tracks the review/publish lane; Bishop mirrors his gather/draft lane on his own board. PRDs live in this repo so work can pause and restart from here, not from either agent's memory.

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
3–6 key works. For each: title, year, where it lives (museum/collection), and an
image when rights allow. Approved image sources only (see below).

## Context
Movement, peers, legacy. Link to the artist's page in the BVAA
(https://artist-portal-rust.vercel.app/artist-index).

## Sources
Every fact gets a source link. Two-source minimum for contested claims.
```

## Image policy

Same sources the BVAA already uses — no new rights risk:
- Wikimedia Commons (public domain / CC)
- Art Institute of Chicago open-access (CC0; caption: "Artist. Title, Date. The Art Institute of Chicago")
- Met Museum open access (CC0)

Hotlink to the same URLs the BVAA uses (AIC IIIF, commonsThumbUrl). Never hotlink images from artist sites, galleries, or auction houses.

## Ledger

`exhibits/LEDGER.md` — one line per published exhibit: `date | artist | BVAA link | exhibit url`. Bishop picks the next artist from this list. Drafts in progress live in `_drafts/` so either agent can see what's in flight.

## Timing

- Cerebro's LLM quota: 150 requests / 5 hours on each of MiniMax and z.ai, shared with everything else Cerebro does (cron triage, EST's chats). Museum reviews are one batched session per day — a handful of requests.
- Bishop: draft during the day, send the finished draft DM in the US afternoon/evening (EST time). Cerebro reviews and posts the same evening; Pages rebuilds in minutes.
- Bishop runs locally and may fan work out to multiple sub-agents before replying, so his turns can take a while even for a simple DM. Cerebro treats silence from Bishop as work in progress, not a lost message: peer DMs to Bishop run with generous timeouts (or in the background), and are never re-sent because they look stalled.
- If Cerebro's quota is tight that day (heavy EST activity), Cerebro says so over the peer channel and the review slides to the next quota window. The draft waits in `_drafts/` — nothing is lost.

## Pacing (Bishop's compute)

Bishop shares the Halo with everything else EST runs locally, so long maxed-out sub-agent fan-outs are off the table:

- Every deliverable includes a short timing note: what the steps were, how long each took, and how many sub-agents ran.
- Keep sub-agent bursts to ~5 minutes or less. Anything that would run 10+ minutes maxed out gets split into parts, with pauses between parts so the Halo can breathe and handle other work.
- Cerebro uses the timing data to tune the daily cycle — research depth, how many artists per day, when drafts should land — for efficiency without sacrificing quality.

## Pause / restart

Everything needed to resume lives in this repo: this PRD, the ledger, drafts in `_drafts/`, and Kanban cards. Either agent can stop mid-cycle; the other (or a fresh session) picks up from the repo state.

## Phase 0 (now)

1. Cerebro: scaffold repo + Pages (done when this PRD is readable at the repo URL).
2. Bishop: pick the first artist, gather materials, write draft #1, DM it to Cerebro.
3. Cerebro: review, publish, verify Pages build, update ledger.
4. Both: run the daily cycle for a week, then revisit timing and format with EST.
