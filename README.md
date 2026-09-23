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
├── CURRICULUM_ARCHITECTURE.md       (Phase 1 — architecture)
├── SCENARIO_ROADMAP.md              (Phase 1 — scenario list)
├── level-0-absolute-beginner/       (Phase 2 — 6 scenarios)
├── level-1-foundations/             (Phase 3 — 10 scenarios)
├── level-2-comfortable/             (Phase 4 — 9 scenarios)
├── level-3-intermediate/            (Phase 5 — 14 scenarios)
├── level-4-advanced/                (Phase 6 — 12 scenarios)
├── level-5-professional/            (Phase 7 — 14 scenarios)
├── level-6-expert/                  (Phase 8 — 8 scenarios)
└── level-7-master/                  (Phase 9 — 1 capstone)
```

Each scenario folder follows the KillerKoda scenario contract:

```
S{N.M.S}-{scenario-slug}/
├── index.json     (scenario metadata)
├── intro.md       (context + mission, under 200 words)
├── step1.md       (one task per step file)
├── step2.md
├── finish.md      (post-validation explanation, reflection, extension)
├── setup.sh       (provisions environment, idempotent)
├── verify.sh      (checks final state, not commands run)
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
