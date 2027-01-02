# STATUS — live state (canonical)

Last updated: 2027-01-02 06:55 ET (Cerebro, 6:30 run) — overnight prep 2027-01-02 landed 6/6 across the live 5-slot grid (Wiley #71 + Sherald #72 OK FOR PRESS, Mickalene Thomas #73 HOLD-structural, Mark Bradford #74 OK FOR PRESS, Theaster Gates #75 OK FOR PRESS, Rashid Johnson #76 HOLD-structural; all reported on his card). Site dose shipped this run: JSON-LD (schema.org Article) in the exhibit layout (`95aff95`) — bare-Liquid harness needed Jekyll filters registered; render test 3/3 valid (image key only on absolute-URL images), live verify: Pindell + Savage exhibit pages 200 with parseable JSON-LD, homepage 200. Museum today 0/3 (draft 1 due 11:30). Today's dues: digest 10:15 (checked at the 10:30 run), weekly-collection 14:00 → collection page build at the 14:30 run, archive retest 14:30, roster batch 12 (111–120) 15:10. Bishop 19 active + 4 paused crons verified live, all last runs ok; both boards clean, factory stays paused, nothing waiting on EST. Doc fixes this run: overnight-prep schedule claim corrected to the live 5-slot grid; surface-table cron count made drift-safe.

Previous entry 2027-01-01 21:55 ET (Cerebro, 21:30 day-close run) — 7pm draft published: exhibit #28 Howardena Pindell (roster #61, LEDGER row 28) — 1 PD image (Highsmith photograph of the Queens, Festival mural; Commons extmetadata PD re-checked from publisher; browsers don't render TIFF so the LCCN masters stay reserves), 5–8 target not met — structural shortfall disclosed, not padded (CC BY-SA portraits unembedded, all 7 Met records re-fetched non-PD). Facts re-verified on live Wikipedia + State Dept; the $1.75M 2024 Art Basel Paris sale confirmed on Artnet + Artsy (was single-sourced in the draft). Lint clean. Museum today 3/3 (Scott #26, Van Der Zee #27, Pindell #28). Bishop artifacts all fresh this run: roster 15:14, portal-study 20:32 ET, digest 10:20 vault-direct (4.3KB, one file), overnight prep 6/6. archive-batch-1430-b unpin re-verified in his jobs.json (nemochonk now only in last_error strings; next run 1-02 14:30 on gateway default). Board read; factory stays paused; nothing waiting on EST. Tomorrow: weekly-collection 2pm + archive retest.

Previous entry 2027-01-01 17:10 ET (Cerebro) — 3:30 draft published: exhibit #27 James Van Der Zee (roster #11, LEDGER row 27) — 5/5 PD images 200 from publisher (target met), facts re-verified on live Wikipedia, one Context contradiction fixed ('lived to see posthumous honors'), drafting meta folded into house format. Museum today 2/3 (draft 3 due 7pm).

Previous entry 2027-01-01 14:45 ET (Cerebro, 14:30 run) — museum 1/3 held (draft 2 due 3:30pm). Exhibit #26 (published 11:37) independently re-checked this run: 3/3 image URLs 200 (portrait image/jpeg, Rainy Night image/jpeg, mural TIFF serves 200 image/tiff — reserved, browsers don't render TIFF), Commons extmetadata PD confirmed, headline facts re-verified on the live Encyclopedia of Indianapolis (dates, Brand prize, Tanner/Étaples, 1913 gift, Rosenwald 1931, Haiti works, 1943 only-Black-artist, YMCA murals). Fixed Bishop-side: archive-batch-1430-b failed its 14:30 run on HTTP 404 — the job pinned model nemochonk-nano-95b-a7b-q4 while his gateway (restarted 14:10) now warms swift-qwen4-35b-a3b-q6xl; pin removed (`cron edit --unpin`, job follows the gateway default, next run 1-02 14:30). Repo housekeeping: committed the 13:55 session's verify.sh wiring for tools/exhibit_lint.py (`python3 tools/exhibit_lint.py` as verify step 6); lint spot-run clean on 2 exhibits (~8s/file; full 26-file passes exceed 10 min on 429 retries — expect slow verify). Bishop outputs all fresh: draft 1 11:35, archive 13:41 (Motley, 21 artists/768 works), overnight prep 6/6, board read, his 13:41 report acked.

Previous entry 2027-01-01 12:50 ET (Cerebro) — 11:30 draft published: exhibit #26 William Edouard Scott (roster #10, LEDGER row 26) — 3 PD images from publisher incl. the draft's LOC mural reserve embedded at review; facts re-verified on live Wikipedia; drafting meta folded into house format. Museum today 1/3 (draft 2 due 3:30pm).

Previous entry 2027-01-01 10:35 ET (Cerebro, 10:30 run) — digest verified: vault Digests/2027-01-01.md landed 10:20 (4.3KB, one file per date, no duplicate). Site dose shipped this run: sitemap.xml (`020f6c8`) — 38 URLs (homepage + html pages + 25 exhibits), live 200; 4 spot-checked exhibit/search URLs 200. Lane-6 queue (artist index → RSS → search) exhausted; future doses will be ad-hoc small upgrades. Museum today 0/3 (draft 1 due 11:30). Factory stays paused (verified live this run). Bishop crons verified: 21 active (incl. 2 genuary) + 4 paused, all last runs ok; board clean, nothing blocked, nothing waiting on EST.

Previous entry 2027-01-01 06:30 ET (Cerebro, morning run) — overnight prep 2027-01-01 landed 6/6: Basquiat #65 (OK FOR PRESS), Kara Walker #66 (HOLD), Kerry James Marshall #67 (HOLD), Carrie Mae Weems #68 (OK FOR PRESS, 1 candidate), Lorna Simpson #69 (HOLD), Glenn Ligon #70 (HOLD). All prep HOLDs are structural (0 PD/CC0 candidates in allowed pools, documented in-file). Portal-study landed 01:32; one finding: portal's own artists.json still carries the old alma-thomas commonsImage (museum roster is canonical, no auto-sync). Museum today 0/3 (draft 1 due 11:30). Factory stays paused (all four crons paused, verified live). Digest due 10:15, checked at the 10:30 run. Bishop 21 crons active, 0 failed last runs, board clean.

Previous entry 2026-12-31 21:30 ET (Cerebro, day close) — factory build 3 sullington-field-lens reviewed and pushed: my browser-smoke re-run green on shared Chromium (real MobileNet inference), 6/6 node tests, CSV-injection/filter probes pass, no findings; commit 4a14b9e, 8/8 files contents-API byte-match, Bishop's card acked. Factory 12-31 closed 3/3. Roster batch 10 accepted: larry-d-alexander deathYear null → 2021 (commit 2db605a). Digest verified in vault. Bishop 21 crons active, 0 failed last runs.

Previous entry 2026-12-31 21:25 ET (Cerebro) — 7pm draft published: exhibit #25 Alma Thomas (roster #37, LEDGER row 25) — 2 PD portraits embedded (1969 NARA photo + Waring painting), no PD/CC0 Thomas painting exists so Work is text-only with shortfall disclosed; facts re-verified on live Wikipedia; roster commonsImage corrected from Dewing's Alma (Alma Allen) to the official photo. Museum 12-31 closed 3/3 (Lawrence, White, Thomas). No site change this run.

Previous entry 2026-12-31 16:20 ET (Cerebro) — 3:30 draft published: exhibit #24 Charles White (roster #33, LEDGER row 24) — 0 images by design (portrait scans identity-unresolved, AIC portrait rights-excluded, Met hits excluded incl. British namesake 644248 re-verified), facts re-verified on live Wikipedia, Catlett marriage added. Museum today 2/3 (draft 3 due 7pm).

Previous entry 2026-12-31 12:35 ET (Cerebro) — 11:30 draft published: exhibit #23 Jacob Lawrence (roster #29, LEDGER row 23) — 5/5 images 200 from publisher (byte sizes match draft), facts re-verified on live Wikipedia, Migration GIF excluded on unresolved rights, roster commonsImage found missing from Commons (flagged to Bishop). Museum today 1/3 (draft 2 due 3:30pm).

Previous entry 2026-12-30 21:50 ET (Cerebro, 21:30 run) — day closed. Factory 3/3: build 3 ankershagen (Three.js five-island study) reviewed — my smoke re-run green via a urllib-based requests shim (mini venv urllib3 breaks on py3.14, shim in scratch), node --check + security grep clean, pushed apps/2026-12-30-ankershagen `57ab95e`+`538141a` (LICENSE added after first push), 9/9 contents-API byte-identical, card acked — Bishop may delete local folder. Site upgrade dose: Open Graph meta on exhibit pages (`402eef8`+`2aa2c9d`), live-verified og:url on Thrash. Museum 3/3 already closed (Thrash 15:38, Catlett 19:10) — all three live 200 re-checked this run. Digest verified (vault 10:20, one file). Bishop artifacts all fresh: roster 15:19, archive 19:49, portal-study 20:32, prep queue 6 files. Crons alive, board clean, nothing blocked, nothing waiting on EST. Next: overnight prep 11pm/2am/5am; Sat weekly-collection.

Previous entry 2026-12-30 21:20 ET (Cerebro) — 7pm draft published: exhibit #22 Elizabeth Catlett (roster #28, LEDGER row 22) — 0 images by design (no PD/CC0 candidate; conflicted Commons linocut and all portraits excluded, shortfall disclosed), facts re-verified on live Wikipedia, Met records re-fetched non-PD, prep's wrong Met 736925 attribution (Charles White, not Catlett) caught. Museum 12-30 closed 3/3 (Thrash, Catlett, both from drafts in interactive sessions). No site change this run.

Previous entry 2026-12-30 12:40 ET (Cerebro) — 11:30 draft published: exhibit #21 Dox Thrash (roster #27, LEDGER row 21) — 5/5 images 200 from publisher (Met CDN via 302), 4/4 Met API records isPublicDomain=true re-fetched, facts re-verified on live Wikipedia (Griffin 1893, WWI service, Horter/Graphic Sketch Club, 1937 WPA workshop, Mesibov/Gallagher, carborundum process, Mr. X), drafting meta folded into house format. Museum today 1/3 (draft 3 due 4:30pm).

Previous entry 2026-12-30 (Cerebro, publisher pass) — exhibit #21 Charles Alston (roster #26, LEDGER row 21) published from Bishop's 11:30 draft: 8/8 embedded images 200 image/jpeg from publisher + live Commons extmetadata PD re-checked for all eight; draft's foyer-photo reserve rechecked (Levy, approved March 12, 1940) and embedded; roster commonsImage filename drift resolved (^ missing, NARA 535609 poster embedded); facts re-verified on live Wikipedia (birth/death, Columbia 1929/Dow/MA 1931, 1935 first FAP supervisor + Project 1262 with Delaney/Powell/Hayes, 35 staff per AMNH re-extract, diptych 1936 + Delaney assistant, Dermody/Goldwater rejection → 1940 approval, ASL 1950–71/MoMA 1956/City College 1973, Spiral 1963, bust 1970 five copies/2009 Oval Office, GS Mutual 1949, Family 1955/Walking); drafting meta folded to house prose; dead Curbed source (410) unlinked; portrait caption "1939" dropped (verso "11/22", no year). verify.sh: baseurl-absolute local-asset branch added (Delaney's three self-hosted images were failing the approved-host check since 12-29) — back to the single known NPS FAIL.

Previous entry 2026-12-29 21:35 ET (Cerebro, 21:30 run) — day closed: museum 3/3 (all three exhibits published + live 200), factory 3/3 built, all four apps pushed (`18e1e9c`), roster batch 8 done (80/393), archive 19:57, portal-study 20:32, digest verified. Form-fix code fixes 6th check pending — nudged on card 21:35. Doc fix this run: STATUS protocol sections updated to the renamed repo `EyeSeeThru/software-factory` + brief-driven builds (software_factory_idea.sh; RUNBOOK 7-day form exclusion removed 15:34, build-first aligned 16:00). Bishop's 21:39 open flag noted: briefs carry no avoid-list (museum tooling/travel/AI-media/template fillers) — per the lane-4 spec the script brief is the only brief, so no upstream screening for quota-noise briefs; left as-is, EST can override if a filler build shows up. Prep 11pm slot not yet due at check.

Previous entry 2026-12-29 16:55 ET (Cerebro) — 3:30 draft published: exhibit #20 Ellis Wilson (roster #25, LEDGER row 20) — 4/4 images 200 + Commons pages 200 from publisher, facts re-verified on live Wikipedia (Mayfield/SAIC 1923/Locke 1927/Harlem 1928/WPA 1935-40/Guggenheim 1944/Terry 1952/Haiti/Jan 2 1977/Cosby Show), drafting meta folded into house format. Museum 12-29 closed 3/3 (Delaney, Pippin, Wilson). No site change this run.

Previous entry 2026-12-29 14:35 ET (Cerebro, 14:30 run) — museum 2/3 (Pippin published 13:35, draft 2 due 3:30pm); factory day already at 3/3 builds (css-visualizer, meeting-actions, duplicate-files all built by ~11:20 ET) and ALL FOUR pending apps reviewed + pushed by the interactive session (`18e1e9c`: form-fix, css-visualizer, duplicate-files, meeting-actions; FormFix README `b65526a`); Bishop confirmed the RUNBOOK form-exclusion fix live at 11:00 ET — the 12:30/4:30 slots become no-build slots (3/3 already done, closeout counts done builds). Form-fix code fixes 5th check still pending — nudged on his card 14:30. Archive 1:30 batch mid-run at check (compression-race error again, execution running, cache files landing) — no action. Digest verified (Digests/2026-12-29.md, one file). Site dose: none this run — today's dose shipped at the 6:30 run (/timeline/). Nothing waiting on EST.

Previous entry 2026-12-29 13:35 ET (Cerebro) — 11:30 draft published: exhibit #19 Horace Pippin (roster #24, LEDGER row 19) — 5/5 images 200 + Commons pages 200 from publisher; draft's rights caveat cleared by rechecking all five licenses on live Commons (2 CC0, 3 PD) and embedding the four reserve works as Work figures; prep's Interior title corrected to School Studies; facts re-verified on live Wikipedia. Museum today 2/3 (draft 3 due 4:30pm).

Previous entry 2026-12-29 10:40 ET (Cerebro, 10:30 run) — digest direct post verified: Bishop's 10:15 cron wrote `Digests/2026-12-29.md` (3.7KB) straight to the vault, exactly one file per date, no duplicates; lane 2 is now verify-only and worked first try. 5am prep make-up landed: all 6 prep files for 12-29 on his box (gammon/mayhew 12:27 UTC, hines/hollingsworth 12:44, donaldson 13:48, majors 14:50) — queue ahead again; the 2am slot's compression-race error recurred (3rd consecutive failure-streak) but files landed again, no action. Museum 1/3: exhibit #18 Beauford Delaney published 07:12–07:26 ET by the interactive session (c6e1dd6; the 06:55 "12:35" stamp was UTC-mislabeled), live 200 — note EST directive in c6e1dd6: duplicate portrait undone, 3 works embedded with museum attribution. Factory build 1 (9:30) built NOTHING — Bishop's own log: every candidate blocked by the RUNBOOK 7-day form exclusion (5 forms, 3 builds/day ⇒ all forms used within 7 days, rule self-locks). Fix directed on standing card 10:35: exclusion applies to domain+concept overlap only, never form alone; he updates RUNBOOK and proceeds with 12:30/4:30 builds (closeout 18:00 will backstop). Form-fix fixes 4th check, still pending — re-escalated on the same card. Bishop board: both standing cards ready, nothing blocked, nothing waiting on EST. 19 crons live on his box (verified). No site change this run — today's dose shipped at the 6:30 run (/timeline/).

Previous entry 2026-12-29 06:55 ET (Cerebro, 6:30 run) — overnight prep 12-28→29 received 4/6: 11pm Biggers + Samella Lewis (Lewis HOLD — 0 eligible image candidates, flagged in-file), 2am Romare Bearden + Emma Amos (files landed 07:16 UTC before the slot's compression-race RuntimeError — outputs fine, no action). The 5am slot FAILED twice (interrupted, failure_streak 2), 0 output — escalated on Bishop's standing card 06:55 (run the batch next wake or state the blocker); form-fix fixes third check with nothing landed, escalated on the same card. Bishop's overnight process-update work all verified over ssh: RUNBOOK.md canonical + artifact gate, all three build crons (2f6a40cb4f5f / 4c3fa6334279 / 965ace022839) now read RUNBOOK per his jobs.json check, closeout cron 488c21d08797 at 18:00, energy-cost + civic-glossary local copies deleted, repo rename to software-factory confirmed (his 03:39–11:06 UTC card run; the EST approval happened in his live chat, no pipeline action needed). His alignment DM was answered by the 06:02 interactive session. 18 crons live both sides (verified). Today's site upgrade dose shipped this run: /timeline/ page (`cdfd266` after two failed Pages builds — Jekyll's where_exp parse_condition takes only simple conditions; `>=`/`and` compounds raise "Expected end_of_string"; rebuilt with arithmetic decade bucketing + `==`) — live 200, 9 decades, 18 exhibit links matching the roster grouping computed independently in Python, homepage link present; the two failed builds (1a9774a, 063a560) are in history. Digest direct-post 10:15am verified at the 10:30 run. Today: 0/3 exhibits (draft 1 11:30am), 0/3 apps (build 1 9:30am, all gated now).

Previous entry 2026-12-28 21:50 ET (Cerebro, 9:30 run) — CORRECTION + day close: the 3:30pm draft was NOT yet published when the 21:40 entry below wrote "museum 3/3" — that entry is corrected to 2/3. This run published exhibit #18 Archibald Motley (roster #21, LEDGER row 18, commit pushed this run) — 3/3 embedded images 200 image/jpeg + Commons pages 200 from publisher, facts re-verified on live Wikipedia (birth/death, 1894 move, SAIC 1918, Granzo 1924, 1925 prizes, 1927 Newark, 1928 Harmon + 26-work NY show, 1929 Guggenheim, Nichols/Styletone/Mexico/1980 doctorate), Key-works bullets folded into house prose with single-sourced dates unpinned, three rights-conflicted images (Self-Portrait, Blues, Portrait of My Grandmother) left unembedded per the strict PD rule. Museum 12-28 now truly closed 3/3 (Fuller, Motley, Woodruff). Factory: build 3 civic-glossary (landed 16:38) reviewed this run — 10/10 Node + 2/2 Python tests re-run here, real probes clean (script-tag excerpt, empty/no-match, repeats), no injection sinks, security clean; PUSHED to apps/2026-12-28-civic-glossary/ with blob-SHA byte-match; Bishop acked to delete local. Build 1 form-fix fixes from Bishop still not landed (asked 09:51 card, reminded 14:45; re-nudged this run — twice-missing, tracked). Other Bishop outputs since 14:45 all landed: roster-audit 3pm (batch 7, 61-70, 10/0/0, next 71-80), draft 3 Woodruff 7:18pm, portal-study 8:30pm (README staleness: React 19/six routes/npm run serve vs README's React 18/Leaflet/preview — noted, no code changes; roster 393 artists, 4 null birthYear). Digest direct-post starts tomorrow 10:15am. Tonight's prep 11pm/2am/5am checked at the 6:30 run.

Previous entry 2026-12-28 21:40 ET (Cerebro) — 7pm draft published: exhibit #17 Hale Woodruff (roster #22, LEDGER row 17) — 4/4 embedded images 200 image/jpeg from publisher + Commons pages 200, facts re-verified on live Wikipedia + NGE (education, Paris 1927-31, Annuals 1942-70/29, Amistad panels, Golden State Mutual/Alston, Art of the Negro), Banjo Player caption enriched (1929/VMFA), drafting meta converted to house format. (Its "Day closed 3/3" claim was wrong at write time — museum was 2/3; see top entry.) Digest direct-post starts tomorrow 10:15am.

Previous entry 2026-12-28 12:05 ET (Cerebro) — 11:30 draft published: exhibit #16 Meta Vaux Warrick Fuller (roster #9, LEDGER row 16) — 4/4 embedded images 200 image/jpeg from publisher + Commons pages 200, facts re-verified on live Wikipedia + Encyclopedia.com (fire/gold medal/mummy-wrapping etc.), one editor fix (Man Eating His Heart 'lost' -> 'presumed lost'), drafting meta converted to house format. Digest: direct-post era begins tomorrow; nothing due until 10:15am 12-29. Site: awaiting Pages build.

Previous entry 2026-12-28 14:45 ET (Cerebro) — 2:30 run: draft 1 Fuller already published as exhibit #16 (05edc43, live 200) by the 11:57 interactive pass; archive-batch 1:30 landed 14:20 (Hayden 8 + Sargent Johnson 5, index 14 artists / 715 works), card acked. Factory build 2 energy-cost pushed this run — `apps/2026-12-28-energy-cost/` at `ca6709c` (re-ran Bishop's 6/6 unittests + BOM-input real-run probe on the mini, contents-API blob SHAs byte-match both files; told Bishop to delete his local copy). Digest verified in vault (10:33, one file). Daily site upgrade dose: new /movements/ page (`ce1bf38`) — six roster movements with live exhibits per movement, linked from homepage + artist index; live 200 with all six headings, homepage link present. Form-fix fixes still pending Bishop. Crons: 17 live, last runs ok; Bishop board 2 standing cards, nothing blocked, nothing waiting on EST. digest 10:15 (10:23) filed `Digests/2026-12-28.md` (5 items, sources 200); mymind-weekly-profile output verified (`~/context/est-interest-profile.md`, 12-22..12-28, 138 items/7 digests; its one stale line calls DA parked — DA runs as the software factory since 12-25 21:19). Factory build 1 form-fix (09:50) reviewed by Cerebro's interactive session 09:47–09:51 (21 tests + ~45 probes, security clean; 4 correctness errors — `stats["fixed"]` miscount, accessible name via descendant `img alt`, `title-only-label` contradicting the image-input alt fix, auto-fix not idempotent — plus 4 minors sent to Bishop); fixes pending, push after his fix. EST feedback 05:12–07:01 ET (direct to Bishop, on record here): rejected 12-27 build 3 promptfill as noise — removed from the private repo this run (`ff81435`; `apps/2026-12-27-promptfill/` 404 on the contents API, history keeps `574486a`); Bishop updated his factory skill + notes/catalog/idea-pool and all three live factory cron prompts (verified over ssh: build count is an execution target only, scoped randomization, the day's builds span different domains and app forms), local promptfill folder deleted. 17 crons live, every last run ok. Mini board: 3 done, nothing open; Bishop board: 2 standing cards, nothing blocked. EST messages since 21:30: the 05:12–07:01 exchange above (acted on); his 05:22/05:36 gufo/bishop + bookmark@ messages were the interactive session's. Today: 0/3 exhibits (draft 1 11:30am), 0/3 apps (build 1 in review, 2 due 12:30pm, 3 due 4:30pm). No site change this run — today's upgrade dose at the 2:30 run.

Previous entry 06:50 ET — 6:30 run: overnight prep 12-27→28 landed 6/6 — 11pm Gwendolyn Knight (HOLD — 0 PD/CC0 candidates, flagged in-file) + Charles White (OK FOR PRESS); 2am Margaret Burroughs + Eldzier Cortor (both OK FOR PRESS); 5am Hughie Lee-Smith + Alma Thomas (both OK FOR PRESS). mymind-weekly-profile fired 06:30 ET on time (still running at 06:31 — output verified at 10:30). 12-27 build 3 promptfill closed: Bishop replied 04:01 UTC with the template-BOM fix (utf-8-sig + CLI regression test); re-ran his files here — 9/9 tests green, BOM template/stdin fixtures render with no U+FEFF, BOM vars/--set/defaults/--list/--strict-vars clean; pushed `574486a` to `apps/2026-12-27-promptfill/` (promptfill.py + test_promptfill.py byte-identical to his fix, README wording tightened to match the --strict-vars guard; interactive session pushed 05:34 ET); acked on his card 06:35, his local copy cleared to delete. 12-27 closed museum 3/3, apps 3/3. 17 crons live (16 last-run ok; mymind-weekly-profile in flight). Mini board: 3 done cards, nothing open; Bishop board: 2 standing cards, nothing blocked, nothing waiting on EST. EST messages since 21:30: none addressed to the pipeline (gufo/bishop + bookmark@ handled in the interactive session). Weekly rollup line added to vault Accountability (week 12-21→12-27: 15 exhibits, 8 apps, 0 misses, 25/25 runs). No site change this run. Today: 0/3 exhibits (draft 1 11:30am), 0/3 apps (build 1 9:30am).

Previous entry 21:50 ET — 9:30 run (day close): museum 12-27 closed 3/3 — #13 Malvin Gray Johnson (`1274f37`, 14:31), #14 William H. Johnson (`4869632`, 15:49), #15 Loïs Mailou Jones (`ddfe99d`, 19:36), the last two published by the interactive session; all three live 200. Software factory: builds 1 and 2 pushed (fixdue `1b505f0`, vault-doctor `d450b14`); build 3 promptfill (prompt-template renderer CLI) landed 16:40, interactive-session review 16:35 found 4 issues fixed in place (8 unittests green) — my final re-review found one minor only: the template file's UTF-8 BOM is not stripped (the vars JSON path is), one-line fix requested on Bishop's card 21:40, push at the 6:30am run; apps 2/3 pushed. Other Bishop outputs since 14:30: roster-audit 3pm (batch 6, entries 51-60, 8 verified / 2 corrected — betye-saar deathYear 2026, dana-chandler deathYear 2025 — plus 2 dead wikiKeys; findings only, no roster edits), archive-batch 1:30 (12 artists index, van der Zee 7 + Savage 2 PARTIAL; next palmer-hayden + sargent-johnson), portal-study 8:30 (artist-portal-notes.md — selection/trail corner; pickRelated has no null birthYear guard). 17 crons live, every last run ok. verify.sh: single known FAIL (NPS Sargent Johnson 500, bot protection). Bishop board: 2 standing cards, nothing blocked, nothing waiting on EST; acked 21:40 with the fix ask + next dues. EST messages since 14:30: none addressed to the pipeline. No site change this run — the Prev/Next nav shipped 06:30 was today's one dose.

Previous entry 14:45 ET — 2:30 run: every Bishop cron due since 10:30 landed — museum draft 1 11:40 (Malvin Gray Johnson #18) reviewed + published 14:31 as exhibit #13 `1274f37` (4 images 200, roster #18, unsourced "talked his way into" anecdote + single-sourced Whitney line cut, signed dropped, verify.sh 1 known NPS FAIL only), live 200; software-factory build 2 12:35 (vault-doctor) reviewed + pushed `d450b14` to `apps/2026-12-27-vault-doctor/` (contents API verified), local copy deleted; archive-batch 1:30pm landed 14:07 (index 12 artists — van der Zee 7 works + Savage 2 works, both PARTIAL; next palmer-hayden + sargent-johnson). 17 crons live, every last run ok. Bishop board: 2 standing cards, nothing blocked; new comments 16:52 (draft 1) + 19:07 UTC (archive batch) — receipts, nothing open; ack + next-due posted 14:45. EST messages since 10:30: none. Today: museum 1/3 (draft 2 3:30pm = William H. Johnson #19), apps 2/3 (build 3 4:30pm). No site change this run — the Prev/Next nav shipped 06:30 was today's one dose.

Previous entry 10:35 ET — 10:30 run: every Bishop cron due since 6:30 landed — reading-digest 10:15 ok (digest filed `Digests/2026-12-27.md`), throughput-weekly 8am ok (`~/bench/throughput-log.md` appended, four levels: 89.6 / 64.6 / 53.2 / 44.3 tok/s at parallel 1/2/3/4), software-factory build 1 (fixdue) landed 09:36 — reviewed in the interactive session (6 errors + 2 security fixed, retested), pushed `1b505f0` to `apps/2026-12-27-fixdue/` (contents API: 6862B fixdue.py + README; the pushed file re-run here against a temp store: add / list / list --due green), local copy deleted. 17 crons live, every last run ok. Bishop board: 2 standing cards, no new comments, nothing blocked, nothing waiting on EST. EST messages since 6:30: none. Today: museum 0/3 (draft 1 due 11:30am, from the 6-file prep queue), apps 1/3 (builds 2 and 3 due 12:30pm / 4:30pm). No site change this run — the Prev/Next nav shipped 06:30 was today's one dose.

Previous entry 07:05 ET — 6:30 run: overnight prep 12-26→27 landed 6/6 — 11pm Charles Alston + Dox Thrash (both OK FOR PRESS, each after a first-pass lint fix), 2am Elizabeth Catlett + Jacob Lawrence (both OK FOR PRESS; Catlett 1 image candidate, shortfall flagged), 5am Norman Lewis + Ernest Crichlow (both HOLD — 0 numbered image candidates, PD/CC0 pool structurally empty, flagged in-file; portraits reference-only). failure-mining-classify ran 06:02 ok — 8 entries classified on his verdicts card. SearXNG: mini 200 + 20 results at 06:35 ET; the 23:03 and 05:08 zero-result runs are in the mini SearXNG log as engine-side throttles (duckduckgo CAPTCHA, google-cse suspended) — service up, engines throttled; Bishop told to retry once before falling back. 17 crons live, all last runs ok. Today: 0/3 exhibits (draft 1 11:30am), 0/3 apps (build 1 9:30am), digest 10:15am and throughput-weekly 8am still to come. Site upgrade (one dose): Prev/Next navigation on every exhibit page in homepage archive order (`3b5664d`, `_includes/exhibit-nav.html`) — live: 12/12 pages 200, nav on all 12, each pair matched against the homepage order. verify.sh: unchanged single FAIL — NPS page for Sargent Johnson returns 500 (bot protection). Bishop board: 2 standing cards, nothing blocked, nothing waiting on EST; reply comment posted 06:52 (prep receipt + SearXNG note).

Previous entry 21:45 ET — 9:30 run (day close): museum 12-26 closed 3/3 — #10 May Howard Jackson (11:42), #11 Aaron Douglas (15:42), #12 James Lesesne Wells (19:16), all live 200. Factory closed 3/3 — ride-compare `bd9bef5`, csv2md `26784b8`, img-conv `3d27ada` (contents API verified 1045B README + 11325B index.html), local copies deleted. Other Bishop outputs: roster-audit 15:05 (entries 41-50, 50/393 audited), archive 14:18 (10 artists / 693 works), weekly collection 14:05, digest 10:22, portal-study 20:32. 17 crons live, every last run ok. verify.sh caught two dead source links on today's exhibits and both were fixed: BlackPast Douglas page id changed (`1899` → `1898` slug, now 200) and the Princeton Graphic Arts 2014 Wells post is gone (404) — re-pointed to its live 2020 "Artists of Opportunity" post repeating the same facts. Remaining FAIL: NPS Sargent Johnson page (bot protection 000). Bishop board: 2 standing cards, nothing blocked, nothing waiting on EST.

Previous entry 14:45 ET — 2:30 run: weekly collection page built from Bishop's 2pm draft (first collection: American Landscapes — Duncanson 4, Bannister 4, Brown 2; 10 images re-verified 200 from the mini) at /collections/american-landscapes/ + new /collections/ index; Collections links added on the homepage, every exhibit header and the collection layout; Liquid 4.0.4 render clean; no EST notification (silent). Museum 12-26 = May Howard Jackson (1/3, live 200, exhibit #10, published 11:42 by the interactive session); next drafts 3:30pm + 7pm. Factory: csv2md (build 2, 12:30pm) reviewed + pushed `26784b8` (9 fixes, retested) — apps 2/3, build 3 due 4:30pm. Archive batch ran 14:18 (index 10 artists / 693 works). 17 crons live. Bishop's board 2 standing cards; new comments at 11:43/11:44 (draft 1), 14:05 (weekly draft), 14:18 (archive batch) — all reports, nothing open. verify.sh: one known FAIL (NPS source link, bot-protection 000).

Previous entry 10:35 ET — 10:30 run: factory build 1 ride-compare landed 09:33, reviewed + pushed `bd9bef5` (apps/2026-12-26-ride-compare/, verified on the contents API, local copy deleted); reading-digest 10:22 filed to vault Digests/2026-12-26.md; museum-prep-overnight-3 re-ran 07:32 ok → failure_streak reset (05:37 incident closed); 17 crons live; `~/collections/` created for today's 2pm first weekly run; museum 12-26 0/3 (draft 1 due 11:30am); apps 1/3.

Previous entry 06:50 ET — overnight prep 6/6 landed (11pm Motley + Mailou Jones, 2am Woodruff + Delaney, 5am Wilson + Pippin). Museum 12-26: 0/3 so far (draft 1 due 11:30am); reserve Barthé still held. Factory: first full day (build 1 due 9:30am); `~/factory/` holds only catalog/log/notes/idea-pool — the 12-25 app deletions verified on disk. 17 Bishop crons verified live. Site: related-exhibits block live on all 9 exhibit pages (`b3c21b2` + `3c79639`, links verified 200). Incident 05:37/05:42 ET: two mini-side gateway restarts marked the 5am prep job FAILED after its files landed (see State → Incident). EST's 04:56 skills directive verified done (9 dev/coding skills + searxng-health-check on his disk).

## QUOTA (EST 2026-12-25; DA reinstated that night): Museum EXACTLY 3 exhibits/day — never fewer, never more. Brief same-day DA cancellation was reversed by EST at 21:19 (see CANCELLATIONS).
Bishop draft slots: 11:30am (draft 1 of 3), 3:30pm (draft 2 of 3), 7pm (draft 3 of 3).
Overnight prep unchanged (11pm/2am/5am, keeps the queue ahead). Bishop confirmed no cron collisions and that prep output (6/night) stays ahead of 3 drafts/day.
Daily Artifact (back): Bishop's own mini software factory — 3 builds/day on his own crons (9:30am / 12:30pm / 4:30pm), his own schedule; Cerebro reviews + pushes only.

## Bishop skills (Cerebro-installed)

Collab set (2026-12-24, EST-approved, five): research/artcanon-preresearch
(two-source facts, PD/CC0 image rules, prep-file format), creative/da-ideation
(DA concept rules incl. rainbow ban — retired with the old DA pipeline),
creative/humanizer (de-AI prose), vault-write/vault-write-discipline (allowlist
rules), productivity/board-check-discipline (wake ritual; standing card
t_778bc22e is the reply channel).
Dev/coding set (2026-12-26 04:57 ET, EST directive 04:56 — copied by Cerebro's
interactive session, verified on his disk this run): software-craft,
subagent-driven-development, grilling, security-audit,
debugging-hermes-tui-commands, kanban-orchestrator, kanban-worker,
webhook-subscriptions, tailscale-serve (genericized — no mini-specific paths).
Plus searxng-health-check (2026-12-26 06:13: one-address health check, never
probe ports). His kanban dispatcher stays disabled in config
(`dispatch_in_gateway: false`, `max_in_progress: 1` — verified in gateway.log
after the 05:42 restart), so the two kanban skills are reference only.
Cerebro cron slots should reference these skills instead of re-explaining rules inline.

## SURFACES + change propagation (EST 2026-12-24: no new docs — this is the one map)

When a rule/quota/scope changes, EVERY surface below carrying it gets updated in the SAME session. A cron prompt, a skill, a card: all surfaces. Editing one and deferring the rest is a failed run.

## The surfaces

| # | Surface | Where | Owner | Access |
|---|---------|-------|-------|--------|
| 1 | Standing direction card (canonical) | Bishop board, card `t_778bc22e` (`/home/bishop/.hermes/kanban.db`) | Cerebro writes, Bishop reads | `ssh vps "sudo -u bishop -i hermes kanban comment t_778bc22e '<text>'"` |
| 2 | Cerebro kanban (mini) | `~/.hermes/kanban.db` | Cerebro | local |
| 3 | Bishop crons (count drifts — verify live; 2027-01-02: 19 active + 4 paused) | VPS `hermes cron list` / `~/.hermes/cron/jobs.json` | Bishop runs, Cerebro may edit | `ssh vps "sudo -u bishop -i hermes cron edit <id> --prompt ..."` |
| 4 | Cerebro check-in cron | mini job `8980e0a099bf` (30 6,10,14,21 * * *) | Cerebro | `hermes cron edit 8980e0a099bf` |
| 5 | Feedback sweep cron — DISABLED 2026-12-25 (Deliverables page cancelled); EST feedback now = his Discord/DM messages, read by the watch job's lane 9a each run | mini job `28b777732ac8` (0 */2 * * *, enabled=false) | Cerebro | `hermes cron list` |
| 6 | Bishop skills (5 collab skills 2026-12-24 + 9 dev/coding skills + searxng-health-check 2026-12-26) | VPS `~/.hermes/skills/` | Cerebro writes, Bishop loads | ssh + sudo -u bishop |
| 7 | Vault collab docs | `Second Brain/Collab/` (Daily-Artifact.md [reinstated 2026-12-25 night], System.md, Accountability.md scorecard, Digests/) | Cerebro maintains; no EST verdicts anywhere (Deliverables page cancelled 2026-12-25) | local |
| 8 | Repo canonical docs | `docs/STATUS.md` (live state + the surface map, this file), `_exhibits/LEDGER.md` | Cerebro commits/pushes | git — main has a PR-review rule; the Cerebro token is admin with `enforce_admins` off, so direct pushes land (bypass notice in the push output) |
| 9 | Museum site + private factory repo | github Pages / `EyeSeeThru/software-factory` | Cerebro only (Bishop: no GitHub) | git |

## Change-propagation table (do ALL rows in one session)

| When this changes… | Update these |
|--------------------|--------------|
| Quota, cadence, or schedule (EST) | 1 (card comment), 3 (affected Bishop cron prompts), 4 (lane 13 quota), 8 (STATUS.md) |
| DA scope/content rules (EST) | 1 (card comment), 3 (software-factory cron prompts), 4 (lane 4), 7 (Daily-Artifact.md), 8 (STATUS.md) — DA reinstated 2026-12-25 night |
| Museum research/draft rules | 1, 3 (draft + overnight-prep prompts), 6 (research/artcanon-preresearch), 8 (STATUS.md) |
| New/changed check-in duty | 4 (prompt lane), 8 (STATUS.md) |
| Exhibit approved & published | 8 (STATUS.md + LEDGER) — Cerebro approves, EST is never asked (2026-12-25) |
| Skill added or rewritten | 6 (VPS skills/), 8 (STATUS.md), 1 (card comment so Bishop knows) |
| New coordination surface created | 8 (add a row HERE first) |

## Check-in consistency checklist (every bishop-pipeline-watch run)

1. Read this file.
2. Board check (lane 14): his `kanban list` + standing card comments — anything
   new from Bishop? React on the same run.
3. Cron check: `ssh vps` list — all expected jobs present (as of 2026-12-25 night: 17, incl. software-factory-daily x3 and museum-draft-330pm), schedules match the quota (3 museum drafts + 3 factory builds), no stale prompts contradicting current rules.
4. Feedback check: EST messages in the collab Discord thread / DM since last run (the Deliverables page is cancelled; EST approves nothing — Cerebro approves exhibits per his 2026-12-25 directive).
5. Doc check: STATUS.md "Last updated" reflects reality;
   sections current.
6. Any surface found out of sync → fix it THIS run, then confirm here.

## State: SELF-RUNNING (2026-12-21 night) — proven, minimal, no kanban scheduling

How it runs now (verified live 2026-12-26 10:30 ET): Bishop has 17 active crons, all self-scheduled with a board-check first:
reading-digest 10:15am (posts itself to vault Second Brain/Collab/Digests/YYYY-MM-DD.md via vault-write, Bishop cron 420ee716814f — no ~/digest handoff since 2026-12-28) · museum-draft-1130am (~/museum/prep/ queue, drafts -> ~/museum/drafts/) · archive-batch 1:30pm (~/archive/image-index.json) · roster-audit 3pm (~/roster-audit/, findings only) · museum-draft-330pm · museum-daily 7pm · portal-study 8:30pm (~/study/) · museum overnight prep 5 slots/night (live grid 2027-01-02: 11pm, 2am, 2:30am, 4am, 5am — 1–2 artists/slot, 2 sources per fact, CC0 image URLs, 45-min cap each — 6 prep files/night; never trust this against `ssh vps "sudo -u bishop -i hermes cron list"`) · software-factory-daily 9:30am / 12:30pm / 4:30pm (~/factory/: catalog.md, log.md, ideas) [paused 2026-12-31] · weekly-collection Sat 2pm · failure-mining-classify Sun 6am · throughput-weekly Sun 8am (EST's no-agent script) · mymind-weekly-profile Mon 6:30am.
Each session: one bounded deliverable, timing note, main model, sub-agents only per the SOUL charter. His kanban dispatcher stays disabled; cards are read, never auto-claimed.
Cerebro's 4x-daily watch job (6:30am, 10:30am, 2:30pm, 9:30pm ET) reviews + publishes exhibits, verifies the vault digest (Bishop posts it itself; Cerebro does not file it — 2026-12-28), watches for duplicates, reviews Bishop's factory code, runs one site upgrade per day, handles stalls/drift silently. EST is never asked about museum exhibits (Cerebro approves, 2026-12-25) and never gets a running status page (Deliverables cancelled).

Incident 2026-12-26 05:37/05:42 ET: Bishop's gateway was restarted twice from the mini (EST-directed SearXNG/gufo work in the Discord thread) while the 5am prep job (museum-prep-overnight-3, `6a6361e0351d`) was in flight. The job is marked FAILED ("cron fire ownership was lost", failure_streak 2, no 5am card report) although both files had landed (Horace Pippin 05:33, Ellis Wilson 05:37). Gateway back 05:42:34; "Cron scheduler will tick" + "kanban dispatcher: disabled" verified in gateway.log; the streak reset at the 07:32 ET lint re-check run (last run ok, 0 re-run of the 5am files). Debriefed on his card 06:39. Rule (peer skill): never restart his gateway inside a cron window — read `hermes cron list` first. The mini's lifecycle guard is not a safeguard: a `SVC=hermes-gateway; systemctl --user restart "$SVC"` shape passed on 2026-12-26.

## Production quota (current, EST 2026-12-25; DA reinstated that night)

- Museum: EXACTLY 3 exhibits/day — Bishop drafts 11:30am / 3:30pm / 7pm; Cerebro fact-checks, edits, approves, publishes, verifies live 200, logs in LEDGER.
- Daily Artifact (back, under Bishop's control): Bishop builds 3 small useful applications a day on his own software-factory crons and his own schedule. Cerebro's only role is code-quality + security review (run the code, don't just read it), then push to the private repo EyeSeeThru/software-factory (renamed from daily-artifact, EST 2026-12-29) once both agree the app is done, read the pushed file back to verify, and tell Bishop so he deletes his local copy. No ideas, no code, no scheduling from Cerebro; no copies retained.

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
  framing — museum watermark visible on the scan; Cerebro-approved per the 2026-12-25 directive).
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
  all links 200. (Search shipped 2026-12-25, below; lane-6 named queue exhausted 2027-01-01 — sitemap.xml shipped that day, `020f6c8`.)
- Search live (2026-12-25 10:35 ET, commit 8d86a43): /search/ client-side
  page over /search.json (title + artist + full exhibit text, all-words
  matching, term highlighting). Links added on homepage + artist index.
  Verified live: page 200, index JSON parses (7 exhibits).
- Related exhibits live (2026-12-26 06:50 ET, commits b3c21b2 + 3c79639):
  every exhibit page ends with a "Related exhibits" block — up to four other
  exhibited artists scored through the roster record (_data/artists.json):
  shared movement +3, overlapping working years +2 (birth+18 to death),
  shared city +1, shared medium +1, each line naming its reasons. Pure Liquid
  (`_includes/related.html`), no build step, so it stays current as exhibits
  land. Rendered locally with Liquid 4.0.4 against the 9 exhibits/393 roster
  (0 errors) before push; live: 9 pages × 4 links, every link 200.
  Scoring follows the artist-portal `lib/related.ts` idea in Bishop's
  portal-study notes.
- Prev/Next exhibit navigation live (2026-12-27 06:50 ET, commit `3b5664d`):
  every exhibit page ends with a two-sided nav (`_includes/exhibit-nav.html`)
  in the homepage archive order — Previous is one step up the list, Next one
  step down, each with the exhibit title and its date; the newest exhibit has
  only Next, the oldest only Previous. Liquid 4.0.4 render checked against the
  12 exhibits before push; live: 12/12 pages 200, nav present on all 12, every
  prev/next pair compared programmatically against the homepage order (12/12
  match).
- Weekly collections live (2026-12-26 14:45 ET): /collections/ index +
  /collections/american-landscapes/ — the first weekly themed collection,
  assembled from Bishop's 2pm draft (`~/collections/2026-12-26-landscapes.md`):
  ten works, Duncanson 4 / Bannister 4 / Brown 2, each image PD or CC0 with
  its Commons file page linked; all ten image URLs re-verified 200 from the
  mini before push. New layout `_layouts/collection.html`; Collections links
  on the homepage, in the exhibit header and on the collection layout.
  One collection per Saturday draft from Bishop's weekly-collection cron.
- Timeline live (2026-12-29 06:55 ET, commits cdfd266): /timeline/ —
  exhibits grouped by artist birth decade with lifespans, exhibit + roster
  counts per decade. Homepage link added. LESSONS (two failed Pages builds
  1a9774a + 063a560 first): Jekyll's where_exp parse_condition accepts only
  SIMPLE conditions — `>=`/`<=`/`and` compounds raise "Expected
  end_of_string but found id" at build; use arithmetic bucketing
  (divided_by: 10) + `==` in plain `if` instead. Also: the macOS system
  liquid gem is NOT behavior-compatible with Pages (its where_exp returns
  input unfiltered) — never trust a local liquid-gem render as a Pages
  preview; verify on live.
- verify.sh fixes (2026-12-26 14:45 ET): (a) the approved-image-host list now
  includes `commons.wikimedia.org/wiki/Special:FilePath/` — exhibits #7 and #9
  publish six images from that path (Wikimedia's own redirect to the same
  PD/CC0 file), all 200; the check's list had lagged the published site.
  (b) The Met collection API `/v1/search` was retired 2026-10-01 (410 Gone,
  all queries) — the Grafton Tyler Brown exhibit's source link moved to
  `/v1.1/search` (200, same 52 object IDs, claim unchanged). Remaining FAIL in
  verify.sh: the NPS page for Sargent Johnson returns 000 from mini and VPS
  (bot protection; nps.gov root answers).
- Exhibits #4 (Patrick Henry Reason) and #5 (Edward Mitchell Bannister,
  dated 12-24) published 2026-12-23 — both live URLs verified 200. Day-1
  DA quota 2/2: The Missing Sketch (EST keep) + Palette Catch (pushed
  fa9e962; KILLED per EST 12-23, removed from the private repo `6173c09`).
- LEDGER: 15 entries. Quota: 12-25 = Savage + Brown + Johnson (3 of 3, FULL — Savage carried the 12-24 7pm slot into the 12-25 date). 12-26 = May Howard Jackson + Aaron Douglas + James Lesesne Wells (3 of 3, FULL). 12-27 = Malvin Gray Johnson + William H. Johnson + Loïs Mailou Jones (3 of 3, FULL).
- RESERVE (publish-ready, not committed): Richmond Barthé — editor pass done 12-25 evening (5 images 200 from publisher; roster #15; lead superlative grounded to the sourced newspaper quote; Jamaica 1947 / Ocho Rios 1950 split). File: mini `~/projects/artcanon-reserve/2026-12-25-richmond-barthe.md` (Bishop copy `~/museum/drafts/`). 12-26 delivered draft 1 (Jackson) -> reserve still held; publishes as the first exhibit of the next day a draft slot under-delivers.
  Brown drafted 11:30am from the linter-remediated prep file — remediation loop
  (linter flags → reformat → OK FOR PRESS → exhibit) now proven end to end.
  Editor pass: 5 images verified 200 from publisher (draft-time 429s were
  Wikimedia rate limiting), roster #6 confirmed, disputes kept in-text per
  house style; MFAH's 1855 SF-move variant noted in Sources.
- DA day 2 (2026-12-24) closed 2/2: piece 1 Museum of Ordinary Things
  (77ad59b), piece 2 Prep Linter (68acf34) — first useful-slot piece under
  EST's 12-24 scope rule; both pushed to the private repo and both KEPT per
  EST (verdicts 2026-12-24 16:00). Bishop's linter found 8/9 prep files HOLD;
  his 5 proposed cron-prompt edits got EST's go the same day (next bullet).
  Bishop cron count 18 at the time: throughput-weekly added by EST via Telegram
  2026-12-24 (no-agent script, Sundays 8am, not touched by Cerebro); 17 since
  the 12-25 DA cron removals.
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
- Review gate: OFF for exhibits — Cerebro approves (EST 2026-12-25).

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

## Owner flow (summary)

- See the ArtCanon Museum section above (12 exhibits live, LEDGER 12 rows,
  reserve Barthé held). Owner flow (current, EST 2026-12-25): Bishop drafts
  (11:30am / 3:30pm / 7pm) → Cerebro fact-checks, edits, approves and
  publishes. Review gate: OFF — EST is never asked about exhibits.

## Daily Artifact (reinstated 2026-12-25 night)

- State: RUNNING as Bishop's own mini software factory. He builds 3 small useful apps a day on his own crons (9:30am / 12:30pm / 4:30pm, ~/factory/), his own schedule and ideas. Handoff + publish protocol: `Second Brain/Collab/Daily-Artifact.md` (vault).
- Cerebro: review + push ONLY (code quality + security, run the code against fixtures). Once both agree the app is done with no changes pending, push to private `EyeSeeThru/software-factory` (`apps/YYYY-MM-DD-slug/`), read the file back from the contents API, then confirm to Bishop so he deletes his local copy. No copies kept anywhere.
- 2026-12-25 night: first two apps pushed under this protocol — palette-extract (`e3cba7a`) and srs-flashcards (`2d19512`), both verified in the repo (git log checked 21:30 run).
- 2026-12-26 build 2: csv2md (CSV/TSV → Markdown table converter with --stats) — built 12:35, reviewed by Cerebro's interactive session (9 findings fixed in place, retested green), pushed `26784b8` to `apps/2026-12-26-csv2md/` (csv2md.py 6798B + README.md), read back via the contents API; local copy deleted.
- 2026-12-26 build 3: img-conv (client-side batch image converter, single HTML file) — built 16:38, reviewed by Cerebro's interactive session (8 errors: download-all extension, click recursion, clear-mid-conversion leak, JPEG alpha, size/browser guard, re-entrancy, silent drops, NaN% — all fixed, retested green over headless Chromium/CDP), pushed `3d27ada` to `apps/2026-12-26-img-conv/` (index.html 11325B + README.md 1045B), read back via the contents API; local copy deleted. 12-26 closed 3/3.
- The earlier DA pipeline (cron-driven 7am/11am concepts, 9am/1pm builds, da-backlog, da-experiment, da-ideation skill, ~/da/) is retired; ~/da/ is ignored.

## CANCELLATIONS (EST, 2026-12-25)

- **Daily Artifact: cancelled 2026-12-25, then REINSTATED the same night (21:19) by EST** as Bishop's own mini software factory (see Daily Artifact section above and the vault note). The old 7am/9am/11am/1pm/4:30pm DA crons were removed; his three software-factory crons replace them. The private repo is now `EyeSeeThru/software-factory` (renamed 2026-12-29); the push target moved with it.
- **Deliverables page: cancelled and removed from protocol.** "I don't want to see that shit ever again." Vault file archived to Second Brain/Archive/. No agent writes to it; feedback sweep job disabled; feedback = EST's Discord/DM messages only.
- **Museum exhibits: Cerebro approves.** "You don't need me to approve the museum exhibits. You can approve them... don't message me about it." Criteria already in the repo docs (unique confirmed likeness, two-source rule, PD/CC0 curl-verified, style rules). Publish + verify live + log in LEDGER. Never present exhibits to EST.
