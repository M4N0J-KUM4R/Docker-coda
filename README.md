# Docker-coda

A scenario-driven Docker curriculum designed to take learners from their first container to
production-grade engineering. Each lab presents a practical situation, then teaches Docker concepts
as they become useful.

> **Repository status:** 67 runnable scenarios are registered across 8 levels and 45 modules. The
> roadmap describes a 74-scenario target; 7 planned scenarios are not yet present.

## Start here

- [`SCENARIO_ROADMAP.md`](./SCENARIO_ROADMAP.md) — registered scenarios and the seven planned gaps.
- [`CURRICULUM_ARCHITECTURE.md`](./CURRICULUM_ARCHITECTURE.md) — curriculum design, progression,
  testing strategy, and scenario contract.
- [`KILLERKODAPATTERNS.md`](./KILLERKODAPATTERNS.md) — implementation reference for KillerKoda
  scenario conventions.
- [`REPO_AUDIT.md`](./REPO_AUDIT.md) — review of the archived legacy scenarios.

## Repository layout

```text
Docker-coda/
├── README.md
├── structure.json                 # Root index for the eight levels
├── CURRICULUM_ARCHITECTURE.md     # Curriculum design and scenario contract
├── SCENARIO_ROADMAP.md            # Registered scenarios and planned gaps
├── KILLERKODAPATTERNS.md          # KillerKoda implementation reference
├── REPO_AUDIT.md                  # Audit of archived legacy material
├── scripts/check_repo.py          # Static repository and shell-syntax checks
├── legacy/                        # Archived scenarios retained for reference
└── level-0-... through level-7-... # Current curriculum scenarios
```

Each level has a `structure.json` that registers its scenarios. A scenario directory contains an
`index.json`, `intro.md`, `setup.sh`, step text, optional step verification scripts, and
`finish.md`.

## Validation

Format every Markdown file consistently (including Killercoda `{{exec}}` code blocks) with:

```bash
python3 scripts/format_markdown.py
```

The formatter uses Prettier 3.6.2 through `npx` and preserves the platform-specific closing-fence
macros.

Run the static checks from the repository root:

```bash
python3 scripts/check_repo.py
```

The checker validates JSON indexes, registered paths, required scenario files, step-file references,
and Bash syntax. It does not run Docker scenarios; those require a working Docker daemon and the
KillerKoda runtime environment.

## Current status

| Item                              | Status |
| --------------------------------- | -----: |
| Levels                            |      8 |
| Module directories                |     45 |
| Registered scenarios              |     67 |
| Planned scenarios                 |     74 |
| Planned scenarios not yet present |      7 |

## Branch policy

- `main` is protected; changes should be proposed through a pull request from `dev`.
- Do not push directly to `main`.

## License

No license has been selected yet. Add one before redistributing the repository.
