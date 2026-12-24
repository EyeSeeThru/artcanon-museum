# SURFACES — coordination surface map (read before touching anything)

One rule above all: **when a rule, quota, or scope changes, EVERY surface
below that carries it gets updated in the SAME session.** A cron prompt is a
surface. A skill is a surface. A card is a surface. Editing one and
"remembering" to do the rest later is how drift happens — don't remember,
check this file.

## The surfaces

| # | Surface | Where | Owner | Access |
|---|---------|-------|-------|--------|
| 1 | Standing direction card (canonical) | Bishop board, card `t_778bc22e` (`/home/bishop/.hermes/kanban.db`) | Cerebro writes, Bishop reads | `ssh vps "sudo -u bishop -i hermes kanban comment t_778bc22e '<text>'"` |
| 2 | Cerebro kanban (mini) | `~/.hermes/kanban.db` | Cerebro | local |
| 3 | Bishop crons (16 jobs) | VPS `hermes cron list` / `~/.hermes/cron/jobs.json` | Bishop runs, Cerebro may edit | `ssh vps "sudo -u bishop -i hermes cron edit <id> --prompt ..."` |
| 4 | Cerebro check-in cron | mini job `8980e0a099bf` (30 6,10,14,21 * * *) | Cerebro | `hermes cron edit 8980e0a099bf` |
| 5 | Feedback sweep cron | mini job `28b777732ac8` (0 */2 * * *) | Cerebro | `hermes cron edit 28b777732ac8` |
| 6 | Bishop skills (5) | VPS `~/.hermes/skills/` | Cerebro writes, Bishop loads | ssh + sudo -u bishop |
| 7 | Vault collab docs | `Second Brain/Collab/` (Daily-Artifact.md tracker, Deliverables.md inbox, Digests/) | Cerebro maintains; Deliverables verdicts are EST's | local |
| 8 | Repo canonical docs | `docs/STATUS.md` (live state), `docs/SURFACES.md` (this file), `exhibits/LEDGER.md` | Cerebro commits/pushes | git |
| 9 | Museum site + private DA repo | github Pages / `EyeSeeThru/daily-artifact` | Cerebro only (Bishop: no GitHub) | git |

## Change-propagation table (do ALL rows in one session)

| When this changes… | Update these |
|--------------------|--------------|
| Quota, cadence, or schedule (EST) | 1 (card comment), 3 (affected Bishop cron prompts), 4 (lane 13 quota), 7 (Daily-Artifact.md), 8 (STATUS.md) |
| DA scope/content rules (EST) | 1, 3 (7am/11am concept + da-backlog prompts), 6 (creative/da-ideation), 7 (Daily-Artifact.md), 8 (STATUS.md) |
| Museum research/draft rules | 1, 3 (draft + overnight-prep prompts), 6 (research/artcanon-preresearch), 8 (STATUS.md) |
| New/changed check-in duty | 4 (prompt lane), 8 (STATUS.md) |
| New deliverable published | 7 (Deliverables.md inbox), 8 (STATUS.md + LEDGER) |
| Skill added or rewritten | 6 (VPS skills/), 8 (STATUS.md), 1 (card comment so Bishop knows) |
| New coordination surface created | 8 (add a row HERE first) |

## Check-in consistency checklist (every bishop-pipeline-watch run)

1. Read this file.
2. Board check (lane 14): his `kanban list` + standing card comments — anything
   new from Bishop? React on the same run.
3. Cron check: `ssh vps` list — all expected jobs present, schedules match the
   quota (2 DA + 2 museum), no stale prompts contradicting current rules.
4. Feedback check: Deliverables.md sweep state — verdicts/comments processed.
5. Doc check: STATUS.md "Last updated" reflects reality; Deliverables.md
   sections current.
6. Any surface found out of sync → fix it THIS run, then confirm here.
