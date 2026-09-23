# Docker-coda

A guided, scenario-driven learning curriculum that takes a complete beginner to professional-grade Docker engineering — built in the KillerKoda interactive learning style.

This is not a command tutorial. Every scenario drops the learner into a small, realistic engineering situation. The concept becomes necessary because the learner cannot complete the mission without it.

---

## What's inside

- **8 levels** — Absolute Beginner, Foundations, Comfortable User, Intermediate, Advanced, Professional, Expert, Master
- **45 modules** organized as a dependency graph
- **74 scenarios** — fully executable, with real `setup.sh` and `verify.sh` per scenario
- **1 open-ended master capstone** with a 100-point evaluation rubric

Estimated learning time: 50–80 hours from zero to Master.

---

## Start here

Read the curriculum architecture first:

- [`CURRICULUM_ARCHITECTURE.md`](./CURRICULUM_ARCHITECTURE.md) — complete curriculum map, dependency graph, testing strategy, failure strategy, mentoring strategy, capstone structure, repo layout, per-scenario file contract, quality checklist.
- [`SCENARIO_ROADMAP.md`](./SCENARIO_ROADMAP.md) — flat list of all 74 scenarios.

---

## Repository layout

```
Docker-coda/
├── README.md                       (this file)
├── structure.json                  (ROOT: lists all 8 levels — KillerKoda entry point)
├── CURRICULUM_ARCHITECTURE.md       (Phase 1 — architecture)
├── SCENARIO_ROADMAP.md              (Phase 1 — scenario list)
├── REPO_AUDIT.md                    (Phase 1.5 — legacy audit)
├── legacy/                          (archived original scenarios, reference only)
├── level-0-absolute-beginner/       (Phase 2 — 6 scenarios, COMPLETE)
│   ├── structure.json              (lists all 6 scenarios directly — two-tier)
│   ├── M0.1-works-on-my-machine/    (module dir on disk, no structure.json inside)
│   │   └── S0.1.1-it-works-on-my-laptop/
│   ├── M0.2-first-container/
│   │   ├── S0.2.1-run-hello-world/
│   │   └── S0.2.2-run-in-background/
│   ├── M0.3-observe-running/
│   │   ├── S0.3.1-whats-running/
│   │   └── S0.3.2-what-did-it-do-logs/
│   └── M0.4-cleanup/
│       └── S0.4.1-machine-full-of-junk/
├── level-1-foundations/             (Phase 3 — pending)
│   └── structure.json              (empty items until scenarios built)
├── level-2-comfortable/             (Phase 4 — pending)
├── level-3-intermediate/            (Phase 5 — pending)
├── level-4-advanced/                (Phase 6 — pending)
├── level-5-professional/            (Phase 7 — pending)
├── level-6-expert/                  (Phase 8 — pending)
└── level-7-master/                  (Phase 9 — pending)
```

### Two-tier structure.json hierarchy (how KillerKoda discovers scenarios)

1. **Root `structure.json`** — lists the 8 levels (treated as "sections" by KillerKoda)
2. **Per-Level `structure.json`** — lists scenarios directly (NOT modules — KillerKoda rejects a third tier)

KillerKoda does NOT support three tiers of nesting. We learned this the hard way: initially tried root → level → module → scenario, and KillerKoda rejected it with "referenced directory is not a scenario" because module directories contained `structure.json` files but no `intro.md`/`setup.sh` directly.

The fix: scenarios are listed directly in each level's `structure.json`, with `path` fields that use nested paths like `M0.1-works-on-my-machine/S0.1.1-it-works-on-my-laptop` to preserve the on-disk module grouping without creating a third tier.

Module directories exist on disk for organization but DO NOT have their own `structure.json`.

Each scenario folder follows the KillerKoda scenario contract:

```
S{N.M.S}-{scenario-slug}/
├── index.json     (scenario metadata)
├── intro.md       (context + mission, under 200 words)
├── step1/
│   ├── text.md    (one task per step file)
│   └── verify.sh  (per-step validation, checks end state not commands run)
├── step2/
│   ├── text.md
│   └── verify.sh
├── finish.md      (post-validation explanation, reflection, extension)
├── setup.sh       (provisions environment, idempotent)
└── assets/        (optional static files)
```

---

## Current status

| Phase | Status |
|-------|--------|
| 1 — Architecture | Done |
| 2 — Level 0 scenarios | Pending |
| 3 — Level 1 scenarios | Pending |
| 4 — Level 2 scenarios | Pending |
| 5 — Level 3 scenarios | Pending |
| 6 — Level 4 scenarios | Pending |
| 7 — Level 5 scenarios | Pending |
| 8 — Level 6 scenarios | Pending |
| 9 — Level 7 capstone | Pending |
| 10 — Polish, mentor guide | Pending |

---

## Branch policy

- `main` is protected. Pushes are blocked by a pre-push hook in this repo.
- All work goes to `dev`.
- Production-ready curriculum gets merged from `dev` to `main` via pull request only.

---

## License

(To be defined — pick one before public release.)
