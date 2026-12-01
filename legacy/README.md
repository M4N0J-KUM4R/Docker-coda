# Legacy Scenarios (Archived)

This directory contains the original 38 KillerKoda scenarios that were in this repo before the
curriculum rebuild. They have been moved here from the repo root (formerly `containers/`,
`dockerfile/`, `images/`, `networks/`, `volumes/`, `docker-compose/`) and are kept for reference
only.

## Why are they archived?

A full audit (`../REPO_AUDIT.md`) reviewed all 38 scenarios against the 10-criterion teaching
philosophy defined in `../CURRICULUM_ARCHITECTURE.md`. The results:

- **0 scenarios** met the SALVAGEABLE AS-IS bar (8+/10 PASS)
- **7 scenarios** needed only MINOR EDITS (kept structure, fix specific gaps)
- **22 scenarios** needed MAJOR REWRITE (theory-first, no hints, no failure-based teaching)
- **9 scenarios** were UNSALVAGEABLE (broken `verify.sh` scripts, anti-pattern verification, or
  orphan scenarios)

The four universal gaps that affected every scenario:

1. **No progressive hints anywhere** — every step handed the learner the exact command
2. **`finish.md` was a recap, not a teaching moment** — no reflection question, no extension
   challenge
3. **Theory-first introductions** — most scenarios pre-taught concepts before posing a problem
4. **Cross-scenario isolation** — scenarios did not reference each other; the directories read as
   disconnected labs

## What is this directory good for?

These scenarios are NOT used by the new curriculum. The new curriculum lives in
`../level-0-absolute-beginner/` through `../level-7-master/` and was written from scratch following
the architecture in `../CURRICULUM_ARCHITECTURE.md`.

However, the legacy scenarios are useful as:

1. **Reference for mental models worth reusing** — the audit identified several strong analogies
   that should inform new scenario writing (e.g., bomb-defusal for CMD/ENTRYPOINT, polite/rude for
   signals, sticky-note for tags)
2. **Reference for verify.sh patterns worth copying** — some scenarios had genuinely clever
   end-state validation (e.g., curling the actual endpoint, asserting image size under a threshold,
   testing a property by attempting a forbidden write)
3. **Reference for setup.sh patterns** — the `registry:2` local container, the SIGTERM-trapping
   container, the fat-image-then-slim-image build are all reusable primitives
4. **Historical context** — to understand what was tried before and why the new curriculum was built
   the way it is

## What should NOT be copied from these scenarios

- **Theory-first introductions** — do not list concepts before posing a problem
- **`cat <<EOF` heredocs that hand the learner complete file contents** — use partially-filled files
  or hints instead
- **Flag-file verification patterns** (`echo "OVERRIDE" > cmd_rule.txt` then
  `grep "OVERRIDE" cmd_rule.txt`) — verify the actual system state, not a marker file
- **No-op verify scripts** (`docker run --rm alpine true`) — every verify must check a meaningful
  end state
- **Disconnected scenarios** — every new scenario must reference at least one previous or next
  scenario

## Directory structure

```
legacy/
├── README.md              (this file)
├── structure.json         (original top-level structure)
├── containers/            (5 scenarios — kernel-vs-userspace, namespaces-cgroups, etc.)
├── dockerfile/            (10 scenarios — basic-recipe, multi-stage, etc.)
├── images/                (7 scenarios — layers-caching, tagging, etc.)
├── networks/              (5 scenarios — network-types, dns-discovery, etc.)
├── volumes/               (5 scenarios — storage-types, bind-magic, etc.)
└── docker-compose/       (6 scenarios — first-compose-up, migration, etc.)
```

For the full per-scenario audit (10-criterion scores, suggested fixes, suggested new-curriculum
mapping), see `../REPO_AUDIT.md`.
