# STATUS — live state (canonical)

Last updated: 2026-12-25 ~21:00 ET (Cerebro) — DAILY ARTIFACT CANCELLED by EST; Deliverables page cancelled + archived; Cerebro now approves museum exhibits himself, EST is never asked. Museum continues at 3 exhibits/day. Reserve: Barthé edited + publish-ready, held (see LEDGER line).

## QUOTA (EST 2026-12-25): EXACTLY 3 museum exhibits/day — never fewer, never more. Daily Artifact CANCELLED by EST the same day (see below).
(Was 2+2 per EST 2026-12-23; exhibits raised to 3 on 2026-12-25 to use Bishop's idle time.)
Bishop draft slots: 11:30am (draft 1 of 3), 3:30pm (draft 2 of 3, NEW cron museum-draft-330pm), 7pm (draft 3 of 3).
Overnight prep unchanged (11pm/2am/5am, keeps the queue ahead). Bishop confirmed no cron collisions and that prep output (6/night) stays ahead of 3 drafts/day.

Bishop: overnight batch pre-research (4+ artists into ~/museum/prep/), exhibit draft 1 at 11am,
exhibit draft 2 at 7pm (both from the prep queue, each DM'd to Cerebro). DA: piece 1 concept 7am
build 9am, piece 2 concept 11am build 1pm, each DM'd to Cerebro. Cerebro reviews and publishes.
Full schedule on Bishop's standing kanban card t_f4ecb74c.

## Bishop skills installed (2026-12-24, EST-approved)

Five skills in Bishop's skills/ tree: research/artcanon-preresearch (two-source
facts, PD/CC0 image rules, prep-file format), creative/da-ideation (DA concept
rules incl. rainbow ban), creative/humanizer (de-AI prose), vault-write/
vault-write-discipline (allowlist rules), productivity/board-check-discipline
(wake ritual; standing card t_778bc22e is the reply channel). Bishop confirmed
receipt on the card. Cerebro cron slots should reference these skills instead
of re-explaining rules inline.

## SURFACES + change propagation (EST 2026-12-24: no new docs — this is the one map)

When a rule/quota/scope changes, EVERY surface below carrying it gets updated in the SAME session. A cron prompt, a skill, a card: all surfaces. Editing one and deferring the rest is a failed run.

## The surfaces

| # | Surface | Where | Owner | Access |
|---|---------|-------|-------|--------|
| 1 | Standing direction card (canonical) | Bishop board, card `t_778bc22e` (`/home/bishop/.hermes/kanban.db`) | Cerebro writes, Bishop reads | `ssh vps "sudo -u bishop -i hermes kanban comment t_778bc22e '<text>'"` |
| 2 | Cerebro kanban (mini) | `~/.hermes/kanban.db` | Cerebro | local |
| 3 | Bishop crons (18 jobs) | VPS `hermes cron list` / `~/.hermes/cron/jobs.json` | Bishop runs, Cerebro may edit | `ssh vps "sudo -u bishop -i hermes cron edit <id> --prompt ..."` |
| 4 | Cerebro check-in cron | mini job `8980e0a099bf` (30 6,10,14,21 * * *) | Cerebro | `hermes cron edit 8980e0a099bf` |
| 5 | Feedback sweep cron | mini job `28b777732ac8` (0 */2 * * *) | Cerebro | `hermes cron edit 28b777732ac8` |
| 6 | Bishop skills (5) | VPS `~/.hermes/skills/` | Cerebro writes, Bishop loads | ssh + sudo -u bishop |
| 7 | Vault collab docs | `Second Brain/Collab/` (Daily-Artifact.md [CANCELLED 2026-12-25], Accountability.md scorecard, Digests/) | Cerebro maintains; no EST verdicts anywhere (Deliverables page cancelled 2026-12-25) | local |
| 8 | Repo canonical docs | `docs/STATUS.md` (live state), `docs/SURFACES.md` (this file), `_exhibits/LEDGER.md` | Cerebro commits/pushes | git |
| 9 | Museum site + private DA repo | github Pages / `EyeSeeThru/daily-artifact` | Cerebro only (Bishop: no GitHub) | git |

## Change-propagation table (do ALL rows in one session)

| When this changes… | Update these |
|--------------------|--------------|
| Quota, cadence, or schedule (EST) | 1 (card comment), 3 (affected Bishop cron prompts), 4 (lane 13 quota), 8 (STATUS.md) |
| DA scope/content rules (EST) | OBSOLETE — DA cancelled 2026-12-25; Bishop DA crons disabled |
| Museum research/draft rules | 1, 3 (draft + overnight-prep prompts), 6 (research/artcanon-preresearch), 8 (STATUS.md) |
| New/changed check-in duty | 4 (prompt lane), 8 (STATUS.md) |
| Exhibit approved & published | 8 (STATUS.md + LEDGER) — Cerebro approves, EST is never asked (2026-12-25) |
| Skill added or rewritten | 6 (VPS skills/), 8 (STATUS.md), 1 (card comment so Bishop knows) |
| New coordination surface created | 8 (add a row HERE first) |

## Check-in consistency checklist (every bishop-pipeline-watch run)

1. Read this file.
2. Board check (lane 14): his `kanban list` + standing card comments — anything
   new from Bishop? React on the same run.
3. Cron check: `ssh vps` list — all expected jobs present (DA crons DISABLED 2026-12-25, project cancelled), schedules match the quota (3 museum), no stale prompts contradicting current rules.
4. Feedback check: EST messages in the collab Discord thread / DM since last run (the Deliverables page is cancelled; EST approves nothing — Cerebro approves exhibits per his 2026-12-25 directive).
5. Doc check: STATUS.md "Last updated" reflects reality;
   sections current.
6. Any surface found out of sync → fix it THIS run, then confirm here.

## State: SELF-RUNNING (2026-12-21 night) — proven, minimal, no kanban scheduling

How it runs now: Bishop has eighteen cron jobs (daytime workstreams approved 2026-12-22: reading-digest 10:15am, portal-study 8:30pm,
da-experiment Fri 2pm, weekly-collection Sat 2pm), all self-scheduled (EST approved
the daytime workstreams 2026-12-22): DA concept 7am, DA build 9am,
museum-preresearch 11am, archive-batch 1pm (artist image index), roster-audit
3pm (findings only), da-backlog 4:30pm, museum-daily 7pm. Each session:
board-check first, one bounded deliverable, timing note, main model, sub-agents only per
the SOUL charter), save to ~/museum/drafts/, timing note, DM Cerebro. His
kanban dispatcher stays disabled; all cards blocked. Cerebro reviews each
draft, publishes to Pages, and its 4x-daily watch job handles stalls, drift, and
resource guards silently. EST gets one link per exhibit (review gate through
~2026-12-28, then auto-publish unless he says keep it). Daily Artifact is ACTIVE per EST (2026-12-22): Bishop drafts and does the
easy code (his crons: 7am concept, 9am builder); Cerebro oversees and
final-edits, reviews code quality/security, and pushes to the PRIVATE repo
github.com/EyeSeeThru/daily-artifact only when satisfied; EST keep/kill.
Canonical DA tracker: EyeOS vault Second Brain/Collab/Daily-Artifact.md. Cerebro is broad coordinator only — Bishop
manages his own time; problems get fixed silently unless they repeat. (2026-12-22 7:50 ET: two stale daily-artifact crons
from ~11am Dec 21 — 7am concept + 9am builder — predate the charter; disabled
by Bishop on Cerebro's word. Only `museum-daily` remains. The 7am cron correctly
refused to write a concept today.

## Production quota (EST, 2026-12-23)

Exactly 2 Daily Artifact pieces + exactly 2 museum exhibits per day — not fewer, not more.
Bishop's cron map after the change: DA p1 7am concept/9am build; DA p2 11am concept-2
(8d426768cd54) / 1pm build-2 (7057db3dd8f3, STATE.md guard); museum-draft-1 11am
(db2adeb6a7f8, drafts from the ~/museum/prep/ queue); museum-daily-2 7pm; overnight prep
11pm (aa72374ff2cc) + 2am (87ad48f2e667): 4+ artists/night, 2 sources per fact, CC0 image
URLs, 45-min cap each. Reading-digest 10:15am, roster-audit 3pm, da-backlog 4:30pm,
portal-study 8:30pm unchanged; da-experiment Fri, weekly-collection Sat unchanged.
Stagger (Cerebro, 2026-12-23): museum-draft-1 shifted to 11:30, archive-batch to 13:30 —
no two Bishop jobs start the same minute; Halo serves EST first.

## ArtCanon Museum

- Exhibit #1 (Henry Ossawa Tanner, 2026-12-21) PUBLISHED —
  https://eyeseethru.github.io/artcanon-museum/exhibits/2026-12-21-henry-ossawa-tanner/
  (verified 200; hero image served from repo assets/; two-source fact-check:
  White House first-painting claim via whitehousehistory.org, Lazarus medal
  via Sartle + Musée d'Orsay).
- Exhibit #2 (Robert S. Duncanson, 2026-12-22) PUBLISHED —
  https://eyeseethru.github.io/artcanon-museum/exhibits/2026-12-22-robert-s-duncanson/
  (Bishop's draft, editor pass: exhibit layout frontmatter added, wording
  kept; image URLs verified 200; facts checked against SAAM artist record).
  2026-12-25: confirmed Notman 1864 portrait added (McCord acc. I-11978.1,
  scan via Dictionary of Canadian Biography, served from repo assets;
  Bishop found the fetchable file, Cerebro verified depiction + rights
  framing — museum watermark visible on the scan; noted for EST's gate).
- Exhibit #3 (Joshua Johnson, 2026-12-23) PUBLISHED —
  https://eyeseethru.github.io/artcanon-museum/exhibits/2026-12-23-joshua-johnson/
  (verified 200; AIC work title corrected to the AIC record — the Commons
  filename carries an outdated title; five hotlinked PD/CC0 images).
- Site fix (2026-12-22 21:55 ET): GitHub Pages bumped to jekyll 3.10
  (github-pages v232), which reads collections from `_exhibits/` — plain
  `exhibits/` stopped being a collection and the homepage exhibit list
  rendered empty all day (regression, not caused by any commit). Renamed
  `exhibits/` → `_exhibits/`; local build + live verify pass (3 exhibits
  listed, artist index links all three).
- Artist index live (2026-12-22): /artists/ — all 393 roster artists from
  artist-portal data (mirrored to repo `_data/artists.json`), exhibited
  artists linked by name, Wikipedia + portal Artist Index links.
- RSS feed live (2026-12-23 10:35 ET): /feed.xml — newest 20 exhibits,
  autodiscovery links on homepage + exhibit layouts. Verified: 3 items,
  all links 200. Next upgrade: search.
- Search live (2026-12-25 10:35 ET, commit 8d86a43): /search/ client-side
  page over /search.json (title + artist + full exhibit text, all-words
  matching, term highlighting). Links added on homepage + artist index.
  Verified live: page 200, index JSON parses (7 exhibits).
- Exhibits #4 (Patrick Henry Reason) and #5 (Edward Mitchell Bannister,
  dated 12-24) published 2026-12-23 — both live URLs verified 200. Day-1
  DA quota 2/2: The Missing Sketch (EST keep) + Palette Catch (pushed
  fa9e962, EST verdict pending).
- LEDGER: 9 entries. Quota: 12-25 = Savage + Brown + Johnson (3 of 3, FULL — Savage carried the 12-24 7pm slot into the 12-25 date).
- RESERVE (publish-ready, not committed): Richmond Barthé — editor pass done 12-25 evening (5 images 200 from publisher; roster #15; lead superlative grounded to the sourced newspaper quote; Jamaica 1947 / Ocho Rios 1950 split). File: mini `~/projects/artcanon-reserve/2026-12-25-richmond-barthe.md` (Bishop copy `~/museum/drafts/`). Publish as the first exhibit of the next day a draft slot under-delivers; if 12-26 delivers 3, it rolls to 12-27.
  Brown drafted 11:30am from the linter-remediated prep file — remediation loop
  (linter flags → reformat → OK FOR PRESS → exhibit) now proven end to end.
  Editor pass: 5 images verified 200 from publisher (draft-time 429s were
  Wikimedia rate limiting), roster #6 confirmed, disputes kept in-text per
  house style; MFAH's 1855 SF-move variant noted in Sources.
- DA day 2 (2026-12-24) closed 2/2: piece 1 Museum of Ordinary Things
  (77ad59b), piece 2 Prep Linter (68acf34) — first useful-slot piece under
  EST's 12-24 scope rule; both pushed to the private repo, EST keep/kill
  pending on Deliverables.md. Bishop's linter found 8/9 prep files HOLD;
  his 5 proposed cron-prompt edits await EST's go (Deliverables.md).
  Bishop cron count now 18: throughput-weekly added by EST via Telegram
  2026-12-24 (no-agent script, Sundays 8am, not touched by Cerebro).
- EST's go on Bishop's 5 cron edits (2026-12-24 16:00, via Deliverables.md
  verdict): lint step (lint-prep.js) added to the 11pm/2am/5am prep prompts,
  OK-preferred line added to both draft prompts, 11pm/2am aligned to
  2 artists/slot — 6/night total. Applied over ssh, verified in his
  jobs.json; standing card updated. Bishop also asked to remediate the
  8 existing HOLD prep files in overnight spare capacity (bounded).
- Artist portraits (2026-12-25 2:30am, EST directive): all confirmed artist
  portraits localized to `assets/portraits/` (Lewis/Bannister NPG, Reason
  NYPL Schomburg, Savage Commons, Tanner World's Work 1909 — new); every
  depiction confirmed before use, live pages verified. Duncanson: confirmed
  likenesses exist (Notman 1864 McCord; Berthelet DIA) but no openly usable
  file obtainable — research task on Bishop's direction card. Joshua Johnson:
  no known likeness exists — no portrait, per policy. Also: LEDGER path fixed
  (`exhibits/` → `_exhibits/`) in STATUS surface map + Bishop's 4 cron
  prompts (commit `36a1e48`).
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

- State: RUNNING under EST's start (2026-12-23) — quota exactly 2 pieces/day
  (>=1 usually useful per EST's 2026-12-24 scope update: small single-use
  tools/apps connected to our work, creative fine as the other slot). Rainbow
  ban stands. Flow: Bishop (concept 7am/11am → build 9am/1pm) → Cerebro
  (review + push to private `EyeSeeThru/daily-artifact`) → EST (keep/kill on
  Deliverables.md). Day 1 and Day 2 both closed 2/2.
- Pieces live in the private repo `pieces/<date-slug>/` (EST-approved home);
  drafts live in the private daily-artifact repo (`drafts/`) and Bishop's local `~/da/drafts/`.

## CANCELLATIONS (EST, 2026-12-25)

- **Daily Artifact: cancelled.** "Cancel everything to do with that shit." Bishop's 5 DA crons disabled (7am concept, 9am build, 11am concept-2, 1pm build-2, 4:30pm backlog); ~/da/backlog.md moved to ~/da/cancelled/. No DA reviews, no DA pushes, no DA reporting. The private daily-artifact repo stays as an archive.
- **Deliverables page: cancelled and removed from protocol.** "I don't want to see that shit ever again." Vault file archived to Second Brain/Archive/. No agent writes to it; feedback sweep job disabled; feedback = EST's Discord/DM messages only.
- **Museum exhibits: Cerebro approves.** "You don't need me to approve the museum exhibits. You can approve them... don't message me about it." Criteria already in the repo docs (unique confirmed likeness, two-source rule, PD/CC0 curl-verified, style rules). Publish + verify live + log in LEDGER. Never present exhibits to EST.
