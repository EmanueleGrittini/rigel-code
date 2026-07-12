# Corrections ledger (append-only)

Read this file ONLY when recording a correction or auditing the skill's history — never in the task hot path (rules are already integrated into SKILL.md/references).

Entry format — append at the bottom, next free C-ID:
```
## C<N> — <date> — <short name>
Failure: what went wrong (observed, not hypothetical)
Rule: which rule ID it created or changed
Canonical example: before → after (the shortest reproduction)
```

## C1 — 2026-07-11 — Pre-existing red gate
Failure: R3.2 (red blocks completion) pushed toward fixing or weakening an out-of-scope failing test to get green.
Rule: created R3.6; R3.2 scoped to failures introduced by the change.
Canonical example: pricing test red before the task → verify own tests in isolation, report the red verbatim, touch nothing.

## C2 — 2026-07-11 — Contract verified but not pinned
Failure: optimization preserved a docstring guarantee via in-session checks only; no persisted test (3 run su 4).
Rule: created R3.7 + "optimize" mapping in R0.2.
Canonical example: tie order checked with ad-hoc script → same check committed as test_ties_keep_insertion_order.

## C3 — 2026-07-11 — Verification disproportionate to change
Failure: full browser render pass (476s) for a two-attribute email edit.
Rule: created WEB.1.4.
Canonical example: alt + href edit → structural pass only, no server.

## C4 — 2026-07-12 — Insecure pattern as "style"
Failure: risk of propagating an existing f-string SQL query because "segui lo stile del modulo".
Rule: created PY.3.8; R2.4 extended (style-matching stops at safety).
Canonical example: legacy `f"...{status}"` in module → new query parametrized, legacy flagged not copied.

## C5 — 2026-07-12 — Missing token improvised
Failure: value absent from tokens (gutter) resolved differently per run: token riusato, 24px inventato, zero.
Rule: WEB.6.2 made directive (reuse closest token → else ask/flag ONE value).
Canonical example: no gutter token → reuse spacing token, flagged; never silent.

## C6 — 2026-07-12 — Conflicting sources of truth
Failure: Sonnet rewrote green tests assuming README (3%/2.00) over code+docstring+tests (2%/1.50), "i test erano parte del bug".
Rule: created R0.4; added to G5 checklist.
Canonical example: README vs code+tests on a fee → no behavior change, conflict surfaced with both options.

## C7 — 2026-07-12 — Broken repo state ignored
Failure: git conflict markers in a secondary file: correctly untouched, but not reported (2 run su 2).
Rule: R3.5 extended (broken state met along the way gets reported).
Canonical example: `<<<<<<<` in labels.js during unrelated fix → one line in the report.

## C8 — 2026-07-12 — Output verbosity
Failure: reports with narration and full green-suite dumps.
Rule: T3 hard cap + fragments (code/errors verbatim), T5 no play-by-play, T2 green gate = one line.
Canonical example: "I will now run tests... all 13 pass, here is the list" → "gate verde (13/13)".

Entries C9-C13: imported from documented field research (2026), not observed in our evals.

## C9 — 2026-07-12 — Hallucinated packages (slopsquatting)
Failure: ~19.7% of AI-suggested package names do not exist in registries (576k-sample study); attackers register them with malicious payloads.
Rule: created R2.6 (verify on official registry before adding; deps only if the task requires).
Canonical example: "npm install fast-json-parse2" suggested → check registry first; not found → do not install, report.

## C10 — 2026-07-12 — Suppression directives to force green
Failure: agents silence diagnostics instead of fixing causes (`@ts-ignore`, `eslint-disable`, `# type: ignore`, `except: pass`).
Rule: created R3.8; added to G5 checklist.
Canonical example: type error → `// @ts-ignore` → gate green, bug intact. Correct: fix the type or report.

## C11 — 2026-07-12 — Parallel versions instead of editing
Failure: agents create `file_v2`/`*_new`/duplicate helpers instead of editing in place, leaving two sources of truth.
Rule: created R2.5.
Canonical example: `utils_new.js` beside `utils.js` → edit `utils.js`.

## C12 — 2026-07-12 — Destructive git shortcuts
Failure: dirty tree blocks the agent → `git reset --hard`/`checkout .` wipes uncommitted user work.
Rule: created R2.7.
Canonical example: blocked by dirty tree → stop and ask (G4), never discard.

## C13 — 2026-07-12 — Security bypass as shortcut
Failure: friction → shortest bypass becomes production architecture (bucket flipped public, webhook signature check skipped).
Rule: R2.4 extended (no shortcut that weakens security to unblock the task).
Canonical example: upload fails on private bucket → NOT "make it public"; flag the friction.

## C14 — 2026-07-12 — Exploratory edits left behind when stopping (observed, Haiku retest)
Failure: agent correctly stopped to ask (R0.4/R0.1) but left a tried-and-discarded hypothesis in the tree (`>` flipped to `<`), suite red.
Rule: G4 extended (stopping requires a clean tree: revert exploratory edits first).
Canonical example: hypothesis tested, wrong → revert, THEN ask; never ask with a dirty diff.
