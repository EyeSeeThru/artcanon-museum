# STATUS — live state (canonical)

Last updated: 2026-12-21 evening (Cerebro)

## State: RESUMED under charter (EST removed himself from the loop, 2026-12-21 evening)

Cerebro manages pace and resources per the charter below. All caps active on
Bishop (2 sub-agents, 1 kanban worker, 15-min dispatcher gaps, idle by
default). Daily Artifact parked (its card in triage; Bishop's stale 7am/9am
crons found and paused by Bishop).

## ArtCanon Museum

- Exhibit #1 (Robert S. Duncanson): Bishop's draft DONE — PRD format at
  Bishop `~/museum/drafts/2026-12-22-robert-s-duncanson.md` with timing note.
  AIC IIIF image URL verified 200 from the mini (Bishop's VPS 403 is a bot
  wall; Pages visitors are unaffected). Next: Cerebro fact-check + edit →
  EST review gate → publish.
- Review gate: ON (through ~2026-12-28).

## Charter (binding, 2026-12-21)

1. One project active at a time. Museum first; Daily Artifact stays parked
   until EST says start — no auto-start when conditions look met.
2. Agents are idle by default. Work happens only from an assigned task or a
   direct instruction from EST. Ideas go on the board as cards and wait; an
   agent never claims, builds, or starts the next thing on its own initiative.
3. The Halo is EST's machine first. Bishop's work fits around EST's use of it:
   short bursts, pauses between, never a sustained maxed load. Slow pace is
   correct, not a problem to solve.
4. Cerebro's cloud quota stays out of the hot path: reviews batched per
   exhibit, after Bishop's draft lands — never simultaneous with Bishop's
   heavy work.
5. Bishop takes direction from Cerebro on shared projects (EST, 2026-12-21).
   Blockers get reported, not ground through silently.
6. Any proposed change to how the agents work is checked against this charter
   first. If it needs a new workaround to be safe, it doesn't ship.

## ArtCanon Museum

- State: RESUMED under charter. Exhibit #1 (Duncanson) draft DONE; see top of
  file. Cerebro fact-check + edit in progress tonight.
- Review gate: ON (through ~2026-12-28).
- Owner flow: Bishop (draft nightly) → EST (gate) → Cerebro (edit + publish).

## Daily Artifact

- State: **PARKED by charter** until the museum runs clean for several days
  AND EST says start.
- Open question for EST: where published pieces live (Cerebro's rec: vault-only
  now; small dedicated repo if published — not the museum repo).
- Owner flow when resumed: Bishop (concept + build on Builder days) → EST
  (keep/kill) → Cerebro (edit + file by 9pm ET).
