# Existing Scenario Audit — Phase 1.5

> Audit of the 38 existing KillerKoda scenarios in `containers/`, `dockerfile/`, `images/`,
> `networks/`, `volumes/`, and `docker-compose/` against the teaching philosophy defined in
> `CURRICULUM_ARCHITECTURE.md`.

---

## Executive Summary

Of the 38 existing scenarios:

| Verdict           | Count | Action                                                                                             |
| ----------------- | ----- | -------------------------------------------------------------------------------------------------- |
| SALVAGEABLE AS-IS | 0     | (none meet the bar — see "Why zero SALVAGEABLE" below)                                             |
| MINOR EDITS       | 7     | Keep the structure, fix specific gaps (hints, reflection, verify bugs)                             |
| MAJOR REWRITE     | 22    | Core idea is sound but the scenario body must be rewritten around a problem-first framing          |
| UNSALVAGEABLE     | 9     | Replace with a fresh scenario — the existing one is fundamentally misaligned or technically broken |

**Headline finding:** Not a single existing scenario meets the full quality bar (8+ out of 10 PASS
on the curriculum criteria). The biggest universal gaps are:

1. **No progressive hints** anywhere — every scenario hands the learner the exact command.
2. **`finish.md` is a recap, not a teaching moment** — no reflection question, no extension
   challenge in any of the 38 scenarios.
3. **Theory-first introductions** — most scenarios pre-teach concepts in `intro.md` before posing a
   problem.
4. **Cross-scenario isolation** — scenarios do not reference each other; the directories read as
   disconnected labs rather than a curriculum.

**Second finding:** Three scenarios in `images/` have **broken `verify.sh` scripts** that check for
files the step text never asks the learner to create. These scenarios literally cannot be passed
as-is:

- `images/01-layers-caching/step1/verify.sh` — greps `layers.txt` for "SEEN" (never created)
- `images/06-image-types/step1/verify.sh` — greps `winner.txt` for "distroless" (never created)
- `images/06-image-types/step2/verify.sh` — greps `secure.txt` for "NO_SHELL" (never created)
- `images/07-image-security/step1/verify.sh` — greps `best_practice.txt` for "101" (never created)

One scenario in `containers/` has a content inconsistency:

- `containers/05-troubleshooting-containers/step1` — `setup.sh` writes "Database Connection Failed"
  to logs, but `step1/text.md` tells the learner they will see "Missing DB_HOST". The fix the
  learner applies does not match the error they observe.

One scenario in `containers/` has a verify bug:

- `containers/04-lifecycle-management/step3/verify.sh` — greps `lifecycle.txt` for "INSTANT", but
  the step text never instructs the learner to create this file.

---

## Salvage vs Rewrite Matrix

The full per-scenario matrix. Each scenario is mapped to its best-fit Level/Module in the new
curriculum.

| #   | Scenario                                 | Verdict       | Score | Suggested Level/Module                                      |
| --- | ---------------------------------------- | ------------- | ----- | ----------------------------------------------------------- |
| 1   | containers/01-kernel-vs-userspace        | MAJOR REWRITE | 3/10  | L0 M0.1 — Works-on-my-machine Problem                       |
| 2   | containers/02-namespaces-cgroups         | MAJOR REWRITE | 4/10  | L3 M3.3 — Resource Limits + L3 M3.1 — Debugging (split)     |
| 3   | containers/03-running-first-container    | MAJOR REWRITE | 4/10  | L0 M0.2 + L1 M1.3 + L1 M1.6 (split into 3+ scenarios)       |
| 4   | containers/04-lifecycle-management       | MINOR EDITS   | 5/10  | L1 M1.3 — Running Containers with Options                   |
| 5   | containers/05-troubleshooting-containers | MINOR EDITS   | 5/10  | L1 M1.4 + L3 M3.1 (split)                                   |
| 6   | dockerfile/01-basic-recipe               | UNSALVAGEABLE | 2/10  | L2 M2.1 — Build-image (rewrite from scratch)                |
| 7   | dockerfile/02-copy-vs-add                | UNSALVAGEABLE | 1/10  | L2 M2.1 — Build-image (fold into build scenario)            |
| 8   | dockerfile/03-arg-vs-env                 | MAJOR REWRITE | 3/10  | L2 M2.3 — Configuration via Environment Variables           |
| 9   | dockerfile/04-interfaces                 | MAJOR REWRITE | 3/10  | L1 M1.6 (EXPOSE) + L1 M1.5 (VOLUME) (split)                 |
| 10  | dockerfile/05-cmd-vs-entrypoint          | UNSALVAGEABLE | 2/10  | L2 M2.1 — Build-image (S2.1.2 CMD vs ENTRYPOINT)            |
| 11  | dockerfile/06-multi-stage                | MINOR EDITS   | 6/10  | L3 M3.7 — Multi-Stage Builds (S3.7.1)                       |
| 12  | dockerfile/07-healthcheck                | MINOR EDITS   | 5/10  | L5 M5.1 — Health Checks and Restart Policies (S5.1.1)       |
| 13  | dockerfile/08-user-instruction           | MAJOR REWRITE | 4/10  | L3 M3.4 — Container Security Basics (S3.4.1)                |
| 14  | dockerfile/09-onbuild                    | MAJOR REWRITE | 3/10  | L3 M3.7 — Multi-Stage (extension scenario)                  |
| 15  | dockerfile/10-stopsignal                 | MAJOR REWRITE | 4/10  | L5 M5.1 — Health & Restart (extension)                      |
| 16  | images/01-layers-caching                 | UNSALVAGEABLE | 0/10  | L2 M2.2 — Layered Filesystem and Build Cache                |
| 17  | images/02-tagging                        | UNSALVAGEABLE | 1/10  | L1 M1.2 — Tags and Registries (S1.2.1, S1.2.2)              |
| 18  | images/03-commit-changes                 | MAJOR REWRITE | 4/10  | L2 M2.1 — Build-image (stepping-stone scenario)             |
| 19  | images/04-save-load                      | MAJOR REWRITE | 4/10  | L3 M3.8 — Working with Registries (air-gapped extension)    |
| 20  | images/05-registry-push-pull             | MAJOR REWRITE | 4/10  | L3 M3.8 — Working with Registries (S3.8.1)                  |
| 21  | images/06-image-types                    | UNSALVAGEABLE | 2/10  | L3 M3.7 — Multi-Stage + L3 M3.4 — Security (split)          |
| 22  | images/07-image-security                 | UNSALVAGEABLE | 1/10  | L3 M3.4 — Container Security Basics                         |
| 23  | networks/01-network-types                | UNSALVAGEABLE | 2/10  | L3 M3.5 — Networks Deep Dive (split: bridge/host → L2 M2.5) |
| 24  | networks/02-dns-discovery                | MAJOR REWRITE | 3/10  | L2 M2.5 — Container-networking (S2.5.2 capstone)            |
| 25  | networks/03-app-db                       | MINOR EDITS   | 5/10  | L2 M2.5 — Container-networking (also M2.3 env vars)         |
| 26  | networks/04-multi-homing                 | MINOR EDITS   | 5/10  | L3 M3.5 — Networks Deep Dive (S3.5.2)                       |
| 27  | networks/05-dns-aliases                  | MAJOR REWRITE | 3/10  | L3 M3.5 — Networks Deep Dive (extension)                    |
| 28  | volumes/01-storage-types                 | MAJOR REWRITE | 3/10  | L1 M1.5 — Saving Data When Containers Die                   |
| 29  | volumes/02-volume-management             | MAJOR REWRITE | 3/10  | L1 M1.5 + L0 M0.4 (cleanup) (split)                         |
| 30  | volumes/03-bind-magic                    | MAJOR REWRITE | 4/10  | L3 M3.6 — Bind Mounts vs Named Volumes (S3.6.1)             |
| 31  | volumes/04-read-only                     | MAJOR REWRITE | 4/10  | L5 M5.3 — Production Image Hardening (S5.3.2 read-only)     |
| 32  | volumes/05-lifecycle                     | MINOR EDITS   | 6/10  | L3 M3.6 — Bind vs Named (capstone)                          |
| 33  | docker-compose/01-first-compose-up       | UNSALVAGEABLE | 2/10  | DELETE — duplicates 01-migration                            |
| 34  | docker-compose/01-migration              | MAJOR REWRITE | 4/10  | L2 M2.4 — Compose-multi (S2.4.1)                            |
| 35  | docker-compose/02-builder                | MAJOR REWRITE | 3/10  | L2 M2.1 — Build-image (Dockerfile-in-compose)               |
| 36  | docker-compose/03-dependencies           | MAJOR REWRITE | 4/10  | L2 M2.4 — Compose-multi (S2.4.2 depends_on is not enough)   |
| 37  | docker-compose/04-config-profiles        | MAJOR REWRITE | 3/10  | L2 M2.3 — Env config + L5 M5.4 — Secrets (split)            |
| 38  | docker-compose/05-production             | MAJOR REWRITE | 3/10  | L5 M5.1 + L5 M5.5 + L5 M5.8 (split)                         |

### Verdict breakdown by directory

| Directory       | Total  | MINOR EDITS | MAJOR REWRITE | UNSALVAGEABLE |
| --------------- | ------ | ----------- | ------------- | ------------- |
| containers/     | 5      | 2           | 3             | 0             |
| dockerfile/     | 10     | 2           | 5             | 3             |
| images/         | 7      | 0           | 3             | 4             |
| networks/       | 5      | 2           | 2             | 1             |
| volumes/        | 5      | 1           | 4             | 0             |
| docker-compose/ | 6      | 0           | 5             | 1             |
| **Total**       | **38** | **7**       | **22**        | **9**         |

---

## Why Zero SALVAGEABLE AS-IS

The bar for SALVAGEABLE AS-IS is 8+ out of 10 PASS on the curriculum criteria. No existing scenario
reaches this bar. The reasons cluster into four universal gaps:

### Gap 1 — No progressive hints (38 of 38 scenarios)

Every scenario in the repo hands the learner the exact command to run. The architecture specifies a
Hint 1 → Hint 4 ladder (direction → clue → concept → specific command) for each step. None of the
existing scenarios has any hint scaffolding at all. This single missing feature caps every
scenario's PASS ceiling at 8/10, and most scenarios fail additional criteria on top.

### Gap 2 — `finish.md` is a recap, not a teaching moment (38 of 38 scenarios)

Every `finish.md` file in the repo is a 1–5 line summary of what the learner just did. The
architecture requires each `finish.md` to include:

- A reflection question (something that makes the learner think)
- An extension challenge (a slightly harder version of the same problem)
- A "Why this matters in real companies" section
- A "What could go wrong" section

Zero existing scenarios include all four.

### Gap 3 — Theory-first introductions (~25 of 38 scenarios)

The architecture specifies that concepts should be introduced at the moment they become necessary to
solve a problem. Most existing scenarios pre-teach the concept in `intro.md` and then "prove" or
"demonstrate" it in the steps. This is the opposite of the philosophy.

Worst offenders:

- `images/01-layers-caching` — intro dumps the entire layer theory before any task
- `networks/01-network-types` — intro lists all 6 driver types as a reference table
- `volumes/01-storage-types` — intro lists all 4 storage types as a taxonomy
- `dockerfile/03-arg-vs-env` — intro is pure definitions

### Gap 4 — Cross-scenario isolation (~35 of 38 scenarios)

Scenarios do not reference each other. The directories read as 38 disconnected labs rather than a
curriculum. Notable exception: `dockerfile/08-user-instruction` is the only scenario that explicitly
references a previous module (Images module, root risk).

---

## Best and Worst Scenarios per Directory

| Directory       | Best Scenario                 | Score | Why                                                                                                  |
| --------------- | ----------------------------- | ----- | ---------------------------------------------------------------------------------------------------- |
| containers/     | 05-troubleshooting-containers | 5/10  | Strongest problem-first intro ("users are screaming, manager is pacing"), failure-based throughout   |
| dockerfile/     | 06-multi-stage                | 6/10  | Best in directory — shows the fat image first, then introduces multi-stage as the fix                |
| images/         | 04-save-load                  | 4/10  | Best problem-first intro ("air-gapped server"), real two-state validation                            |
| networks/       | 04-multi-homing               | 5/10  | Two failure demos, named industry pattern (Bastion Host/DMZ)                                         |
| volumes/        | 05-lifecycle                  | 6/10  | Best intro (real FAQ), strong mental models (Hot-Swap Myth, Recreation Pattern)                      |
| docker-compose/ | 03-dependencies               | 4/10  | Real production failure framing (Connection Refused), teaches the critical "started ≠ ready" concept |

| Directory       | Worst Scenario                            | Score | Why                                                                                                                     |
| --------------- | ----------------------------------------- | ----- | ----------------------------------------------------------------------------------------------------------------------- |
| containers/     | 01-kernel-vs-userspace                    | 3/10  | No `verify.sh` files exist, theory-first, no reflection/extension                                                       |
| dockerfile/     | 05-cmd-vs-entrypoint                      | 2/10  | Best mental model in the directory (bomb-defusal), but verify scripts only check flag files — the textbook anti-pattern |
| images/         | 01-layers-caching                         | 0/10  | 0 PASS. Broken verify.sh, pure theory dump, no hints, no reflection, no extension, no failure                           |
| networks/       | 01-network-types                          | 2/10  | Theory-dump intro, 4 of 6 verify scripts are no-ops, isolated                                                           |
| volumes/        | 01-storage-types and 02-volume-management | 3/10  | Theory-dump intros, no hints, no reflection, no extension                                                               |
| docker-compose/ | 01-first-compose-up                       | 2/10  | Orphan scenario not registered in `structure.json`, duplicates `01-migration`, content too thin                         |

---

## Per-Directory Detailed Findings

### containers/ — 5 scenarios

| Scenario                      | Verdict       | Score | Key Strength                                                              | Key Problem                                                                                 |
| ----------------------------- | ------------- | ----- | ------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------- |
| 01-kernel-vs-userspace        | MAJOR REWRITE | 3/10  | Strong "engine room vs furniture" mental model                            | No verify.sh files; theory-first; no reflection/extension                                   |
| 02-namespaces-cgroups         | MAJOR REWRITE | 4/10  | Real end-state validation including memory-limit value check              | Explicitly bails out of the OOM kill demo ("we won't crash it today")                       |
| 03-running-first-container    | MAJOR REWRITE | 4/10  | Best verify.sh files in directory (step 5 actually curls nginx)           | Spans 4+ new-curriculum modules in one scenario; no progressive hints                       |
| 04-lifecycle-management       | MINOR EDITS   | 5/10  | Best mental models in directory (polite/rude signals, immortal container) | step3 verify.sh bug: greps `lifecycle.txt` for "INSTANT" (never created)                    |
| 05-troubleshooting-containers | MINOR EDITS   | 5/10  | Strongest problem-first intro in directory; failure-based throughout      | step1 content mismatch: setup writes "DB connection failed", step expects "Missing DB_HOST" |

### dockerfile/ — 10 scenarios

| Scenario             | Verdict       | Score | Key Strength                                                         | Key Problem                                                                                                       |
| -------------------- | ------------- | ----- | -------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------- |
| 01-basic-recipe      | UNSALVAGEABLE | 2/10  | End-state verify (pwd == /app) is the right pattern                  | No problem, no failure, no hints — pure command tourism                                                           |
| 02-copy-vs-add       | UNSALVAGEABLE | 1/10  | Auto-extraction demo is memorable                                    | `magic.txt` flag-file verification — worst anti-pattern                                                           |
| 03-arg-vs-env        | MAJOR REWRITE | 3/10  | The "ARG disappears at runtime" reveal is the right kind of surprise | No reflection; misses ARG-as-security-footgun (visible in `docker history`)                                       |
| 04-interfaces        | MAJOR REWRITE | 3/10  | "EXPOSE is like a Wet Floor sign — doesn't mop the floor" analogy    | Two unrelated topics crammed into one scenario; verify admits it doesn't check end state                          |
| 05-cmd-vs-entrypoint | UNSALVAGEABLE | 2/10  | Bomb-defusal analogy is the strongest mental model in the directory  | Verify scripts check `cmd_rule.txt`/`entry_rule.txt` flag files, not container behavior                           |
| 06-multi-stage       | MINOR EDITS   | 6/10  | Best in directory — shows fat image first, then introduces fix       | Trivial binary (`int main() { return 0; }`) makes lesson feel fake                                                |
| 07-healthcheck       | MINOR EDITS   | 5/10  | "Sabotage!" step is exactly the right failure-based pattern          | Fake `nc` server is hacky and distracting                                                                         |
| 08-user-instruction  | MAJOR REWRITE | 4/10  | Only scenario that explicitly references a previous module           | No mental model for _why_ non-root matters; misses numeric UID best practice                                      |
| 09-onbuild           | MAJOR REWRITE | 3/10  | "Time Bomb" mental model is memorable                                | Doesn't let learner experience the failure (mysterious error from empty Dockerfile); no comparison to multi-stage |
| 10-stopsignal        | MAJOR REWRITE | 4/10  | "Polite request, not a power button" analogy is excellent            | Doesn't demonstrate the failure (slow SIGKILL); misses PID 1 / `tini`/`dumb-init`                                 |

### images/ — 7 scenarios

| Scenario              | Verdict       | Score | Key Strength                                                    | Key Problem                                                                                                      |
| --------------------- | ------------- | ----- | --------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- |
| 01-layers-caching     | UNSALVAGEABLE | 0/10  | Uses real `docker history alpine` against a real image          | **Broken verify.sh** (greps `layers.txt` for "SEEN" — never created); pure theory dump                           |
| 02-tagging            | UNSALVAGEABLE | 1/10  | Sticky-note/twin/sticker mental model is strong                 | No problem statement; hardcoded digest hash will rot over time                                                   |
| 03-commit-changes     | MAJOR REWRITE | 4/10  | Best verify.sh in directory — actually validates the end state  | No hints; happy-path only; "Module 5" reference is wrong per new curriculum                                      |
| 04-save-load          | MAJOR REWRITE | 4/10  | Strongest problem-first intro in directory (air-gapped server)  | Typos ("verified" → `alpine-backup.tar`, "simulatie" → "simulate"); doesn't compare to `docker export`           |
| 05-registry-push-pull | MAJOR REWRITE | 4/10  | Uses `registry:2` as local container — clever cheap simulation  | No hints; no reflection; misses `docker login`/auth                                                              |
| 06-image-types        | UNSALVAGEABLE | 2/10  | Ubuntu/Alpine/Distroless/Scratch size comparison is useful info | **Broken verify.sh** (greps `winner.txt`/`secure.txt` — never created); doesn't teach how to BUILD a small image |
| 07-image-security     | UNSALVAGEABLE | 1/10  | "Permission denied!" demo is a visceral failure-based moment    | **Broken verify.sh** (greps `best_practice.txt` for "101" — never created); very thin coverage                   |

### networks/ — 5 scenarios

| Scenario         | Verdict       | Score | Key Strength                                                                     | Key Problem                                                                                   |
| ---------------- | ------------- | ----- | -------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------- |
| 01-network-types | UNSALVAGEABLE | 2/10  | Covers all 6 driver types including rare macvlan/ipvlan                          | Theory-dump intro lists all drivers before any problem; 4 of 6 verify scripts are no-ops      |
| 02-dns-discovery | MAJOR REWRITE | 3/10  | Best failure-first framing in directory ("The Failure" → "The Success")          | Single step only; no room for progressive hints; doesn't explain embedded DNS at 127.0.0.11   |
| 03-app-db        | MINOR EDITS   | 5/10  | Realistic app+DB pattern; real Redis image and `redis-cli`                       | Happy-path only — no failure demo to anchor the lesson                                        |
| 04-multi-homing  | MINOR EDITS   | 5/10  | Best in directory — two failure demos, named industry pattern (Bastion Host/DMZ) | Verify checks positive case but not the negative case (attacker CANNOT reach DB)              |
| 05-dns-aliases   | MAJOR REWRITE | 3/10  | Realistic scaling problem framing                                                | Pure happy-path — never demonstrates the dead-replica problem (whole point of load balancing) |

### volumes/ — 5 scenarios

| Scenario             | Verdict       | Score | Key Strength                                                          | Key Problem                                                                                 |
| -------------------- | ------------- | ----- | --------------------------------------------------------------------- | ------------------------------------------------------------------------------------------- |
| 01-storage-types     | MAJOR REWRITE | 3/10  | Failure-based teaching via dangling anonymous volume trap             | Theory-dump intro lists all 4 types; tmpfs verify doesn't actually confirm data was cleared |
| 02-volume-management | MAJOR REWRITE | 3/10  | Excellent end-state verification across all 3 steps                   | Intro is a topic statement, not a problem                                                   |
| 03-bind-magic        | MAJOR REWRITE | 4/10  | "Edit → Rebuild → Run vs Edit → Refresh" mental model is strong       | Only 1 step — far too thin; all happy-path                                                  |
| 04-read-only         | MAJOR REWRITE | 4/10  | Clever verify.sh — tests the property by attempting a forbidden write | Intro spoils the answer (`:ro`) before the learner tries; only 1 step                       |
| 05-lifecycle         | MINOR EDITS   | 6/10  | Best intro in directory (real FAQ); multiple strong mental models     | Still no progressive hints; `docker cp` step feels slightly off-theme                       |

### docker-compose/ — 6 scenarios

| Scenario            | Verdict       | Score | Key Strength                                                                  | Key Problem                                                                                    |
| ------------------- | ------------- | ----- | ----------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------- |
| 01-first-compose-up | UNSALVAGEABLE | 2/10  | Brief and approachable                                                        | Orphan scenario — not in `structure.json`; duplicates `01-migration`                           |
| 01-migration        | MAJOR REWRITE | 4/10  | Hard-Way-vs-Easy-Way contrast is strongest pedagogical move in directory      | Full YAML given via `cat <<EOF` heredoc — learner never writes a line                          |
| 02-builder          | MAJOR REWRITE | 3/10  | "Modify app.py → rebuild" loop is a real developer workflow                   | Learner never actually experiences the stale-image failure (described, not lived)              |
| 03-dependencies     | MAJOR REWRITE | 4/10  | Best problem-first intro in directory (Connection Refused)                    | Learner never sees the crash — failure is described, not experienced                           |
| 04-config-profiles  | MAJOR REWRITE | 3/10  | Two clean problem statements (secrets in YAML, debug in prod)                 | Verify admits it can't verify the profile was actually exercised                               |
| 05-production       | MAJOR REWRITE | 3/10  | Kill-and-observe-restart sequence is best failure-based teaching in directory | Intro has a counting bug ("two things" → lists three); `deploy:` is swarm-only (noted nowhere) |

---

## Critical Bugs Found (must fix regardless of verdict)

These bugs exist in scenarios that may otherwise be salvageable. Fix them during the migration
regardless of the verdict.

| Bug                                                                                            | Impact                                                                    |
| ---------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------- |
| `containers/04-lifecycle-management/step3/verify.sh` greps `lifecycle.txt` for "INSTANT"       | Step cannot pass — file never created by step instructions                |
| `containers/05-troubleshooting-containers/step1/text.md` expects "Missing DB_HOST"             | Content mismatch — `setup.sh` writes "Database Connection Failed" instead |
| `images/01-layers-caching/step1/verify.sh` greps `layers.txt` for "SEEN"                       | Scenario cannot pass — file never created                                 |
| `images/06-image-types/step1/verify.sh` greps `winner.txt` for "distroless"                    | Scenario cannot pass — file never created                                 |
| `images/06-image-types/step2/verify.sh` greps `secure.txt` for "NO_SHELL"                      | Scenario cannot pass — file never created                                 |
| `images/07-image-security/step1/verify.sh` greps `best_practice.txt` for "101"                 | Scenario cannot pass — file never created                                 |
| `dockerfile/02-copy-vs-add/step2/text.md` has duplicate `docker build -t app-add .` line       | Cosmetic typo                                                             |
| `images/04-save-load/step1/text.md` has typos: "Verify the file verified exists" + "simulatie" | Cosmetic typos                                                            |
| `docker-compose/05-production/intro.md` says "two things" but lists three                      | Counting bug                                                              |
| `docker-compose/01-first-compose-up` is not in `docker-compose/structure.json`                 | Orphan scenario — not registered in the directory index                   |

---

## Recommended Migration Strategy

### Option A — Clean Rebuild (recommended)

Do not attempt to migrate existing scenarios. Build all 74 new-curriculum scenarios from scratch
following the architecture in `CURRICULUM_ARCHITECTURE.md`. Use the existing scenarios only as
reference material for:

- **Mental models worth keeping**: bomb-defusal (CMD/ENTRYPOINT), polite/rude signals (lifecycle),
  sticky-note (tags), Bastion Host/DMZ (multi-homing), Edit→Rebuild vs Edit→Refresh (bind mounts)
- **Failure-based patterns worth emulating**: fat-image-then-fix (multi-stage),
  sabotage-then-observe (healthcheck), forgot-the-volume (lifecycle), hard-way-then-easy-way
  (compose migration)
- **Verify.sh patterns worth copying**: curl the actual endpoint (containers/03 step5), assert image
  size < 20MB (dockerfile/06 step2), test property by attempting forbidden write (volumes/04),
  assert DNS-by-name works (networks/02)
- **Setup.sh patterns worth copying**: `registry:2` as local container (images/05), SIGTERM-trapping
  container (containers/04 step3)

Archive the existing scenarios in `legacy/` so they remain accessible as reference but do not
pollute the new curriculum.

**Effort**: ~50–80 hours (matches the original curriculum estimate) **Risk**: Low — clean slate, no
inherited technical debt

### Option B — Selective Salvage

Migrate the 7 MINOR EDITS scenarios into the new curriculum structure with their specific fixes
applied. Build the remaining 67 scenarios from scratch.

| Existing Scenario                        | → New Scenario                        | Specific Fixes                                                              |
| ---------------------------------------- | ------------------------------------- | --------------------------------------------------------------------------- |
| containers/04-lifecycle-management       | L1 M1.3 — Running with Options        | Fix step3 verify bug; add hints; add reflection/extension                   |
| containers/05-troubleshooting-containers | L1 M1.4 — Talk to Running             | Fix step1 content mismatch; add hints; add reflection/extension             |
| dockerfile/06-multi-stage                | L3 M3.7 S3.7.1 — Make Image 20MB      | Make binary print "Hello"; add hints; add extension (scratch 5MB challenge) |
| dockerfile/07-healthcheck                | L5 M5.1 S5.1.1 — Add Health Check     | Replace fake `nc` server with real HTTP endpoint; add restart-policy step   |
| networks/03-app-db                       | L2 M2.5 — Container Networking        | Add failure step (stop DB, restart with diff name); add reflection          |
| networks/04-multi-homing                 | L3 M3.5 S3.5.2 — Isolate Two Services | Fix verify to check negative case (attacker CANNOT reach DB); add hints     |
| volumes/05-lifecycle                     | L3 M3.6 — Bind vs Named (capstone)    | Add hints; expand finish.md; consider splitting `docker cp` step            |

**Effort**: ~5–10 hours for the 7 salvageable scenarios + ~45–70 hours for the 67 new scenarios =
~50–80 hours total **Risk**: Medium — salvaged scenarios may inherit tonal inconsistencies with
freshly-written ones

### Option C — Full Migration Attempt

Migrate all 38 scenarios. Apply MAJOR REWRITE to 22, MINOR EDITS to 7, and replace the 9
UNSALVAGEABLE ones.

**Effort**: ~80–120 hours ( rewriting 22 scenarios is barely cheaper than writing fresh) **Risk**:
High — risk of inheriting structural problems (theory-first intros, single-step scenarios, isolated
scenarios) that are expensive to refactor incrementally

### Recommendation

**Option A** for the new curriculum structure (level-0 through level-7). Move the existing scenarios
into a `legacy/` directory for reference. Pull specific mental models, failure patterns, and
verify.sh patterns from the audit above into the new scenarios as inspiration.

This gives the cleanest curriculum and avoids inherited technical debt.

---

## Next Steps

After this audit, the recommended sequence is:

1. **Decision point** — choose Option A, B, or C from above.
2. **If Option A or B**: Move existing scenarios to `legacy/` (or delete the 9 UNSALVAGEABLE ones)
   and begin Phase 2 (Level 0 scenarios) on a clean slate.
3. **If Option C**: Begin migration module-by-module, starting with the lowest-effort wins (the 7
   MINOR EDITS scenarios).

This audit will be referenced during Phase 2–9 to inform which mental models, failure patterns, and
verify techniques to reuse from the existing scenarios.

---

## Appendix — Per-Scenario Score Detail

The full per-scenario 10-criterion breakdown is in the worklog at `/home/z/my-project/worklog.md`
(appended by the 6 review agents). Each scenario has all 10 criteria scored as PASS/PARTIAL/FAIL
with a one-line reason.

The 10 criteria are:

1. Problem-first introduction
2. Just-in-time concept introduction
3. Progressive hints (Hint 1 → Hint 4 ladder)
4. Final-state validation (not command-history validation)
5. Failure-based teaching
6. Senior engineer tone (no forbidden words)
7. Reflection + extension in `finish.md`
8. Mental models / analogies
9. Technical depth
10. Connected to other scenarios
