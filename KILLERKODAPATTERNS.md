# Killercoda Scenario Patterns — Canonical Reference

> Source of truth for how to build scenarios in this curriculum. Every pattern documented here is
> verified against the official Killercoda scenario-examples repository
> (https://github.com/killercoda/scenario-examples, 19 example scenarios, commit `3d03034`, April
> 2026).

Before writing or modifying any scenario in this repo, read this file. The
CURRICULUM*ARCHITECTURE.md describes the \_teaching* philosophy; this file describes the _technical_
mechanics.

---

## 1. The Five Hard Truths

These are the things we got wrong in our first iterations. Each one cost us a full round-trip with
the user. Memorize them.

### 1.1 The scenario repo is NOT mounted in the learner environment

When a learner opens a scenario, Killercoda provisions a fresh Ubuntu container (the
`imageid: "ubuntu"` env). The scenario directory — the one in our GitHub repo with `intro.md`,
`step1/text.md`, `verify.sh`, `setup.sh` — does NOT exist on the learner's machine. It is on the
Killercoda server only.

The learner's working directory is `/root/`. Nothing else from the scenario repo is accessible.

**Implication:** any code that references `$(dirname "$0")`, `$SCENARIO_DIR`, `assets/app.py`,
`intro.md`, etc. — either in `setup.sh` or in step text — will fail.

### 1.2 The `assets` block in `index.json` DOES work — but only if you get the schema right

We initially tried it and it didn't work. The official `upload-assets` example proves it does work.
The likely cause of our earlier failure: wrong host key, or files placed outside the `assets/`
directory, or no `assets/` directory at all.

**Canonical schema:**

```json
{
  "details": {
    "assets": {
      "host01": [
        { "file": "app.py", "target": "/root", "chmod": "+w" },
        { "file": "Dockerfile", "target": "/root", "chmod": "+w" }
      ]
    }
  }
}
```

- The host key is **`host01`** — not `host1`, not `node1`, not `host`. Exactly `host01`.
- `file` is relative to a directory named `assets/` at the scenario root. Files outside `assets/`
  cannot be uploaded via the assets block.
- `target` is an absolute path on the learner's machine, or `~/` for the home directory. Killercoda
  creates the directory if it doesn't exist.
- `chmod` is optional. Use `"+x"` for executable scripts, `"+w"` for writable files.
- Globs are supported: `"*"`, `"**"`, `"**/*.json"`, `"app*/**/*.*"`.

### 1.3 `{{exec}}` goes ON the closing fence line, NOT on its own line below

We were writing:

```markdown
\`\`\`bash echo hi \`\`\` {{exec}}
```

The correct pattern is:

```markdown
\`\`\`bash echo hi \`\`\`{{exec}}
```

The marker appends directly to the closing triple-backticks. Every single `{{exec}}` block in the
official repo (33 occurrences verified via grep) follows this pattern.

### 1.4 `setup.sh` is wired via `intro.background`, NOT `intro.setup`

There is no `intro.setup` field in the Killercoda schema. The conventional filename is `setup.sh`
(carried over from Katacoda muscle memory), but the `index.json` field that runs it is
`intro.background`:

```json
{
  "details": {
    "intro": {
      "text": "intro.md",
      "background": "setup.sh"
    }
  }
}
```

### 1.5 Docker is pre-installed on the `ubuntu` image

We don't need to `apt-get install docker.io` in `setup.sh`. The `network-traffic` official example
runs `docker run -d -p 80:80 nginx:alpine` directly on `imageid: "ubuntu"` with no Docker
installation step. Use `imageid: "ubuntu"` for all Docker-coda scenarios.

---

## 2. The Three Available `imageid` Values

Verified by grepping every `index.json` in the official repo:

| `imageid`                   | Purpose                                   | Docker available?     |
| --------------------------- | ----------------------------------------- | --------------------- |
| `ubuntu`                    | Plain Ubuntu shell                        | Yes — pre-installed   |
| `kubernetes-kubeadm-1node`  | Single-node Kubernetes cluster            | Yes (uses containerd) |
| `kubernetes-kubeadm-2nodes` | 2-node cluster (control-plane + 1 worker) | Yes (uses containerd) |

For all Docker-coda scenarios: use `imageid: "ubuntu"`.

For the Level 5+ scenarios that simulate a Kubernetes context: use `kubernetes-kubeadm-1node` or
`kubernetes-kubeadm-2nodes`.

---

## 3. Canonical `index.json` Schema

Union of every field seen across all 19 official example scenarios. Required fields: `title`,
`backend.imageid`. Everything else is optional.

```json
{
  "title": "string (REQUIRED)",
  "description": "string (OPTIONAL — shown in scenario listing)",

  "details": {
    "intro": {
      "title": "string (OPTIONAL)",
      "text": "path/to/intro.md (REQUIRED if intro present)",
      "foreground": "path/to/intro-foreground.sh (OPTIONAL)",
      "background": "path/to/setup.sh (OPTIONAL — THIS is where setup.sh goes)"
    },

    "steps": [
      {
        "title": "string (OPTIONAL — but we always set it)",
        "text": "path/to/step.md (REQUIRED)",
        "foreground": "path/to/step-foreground.sh (OPTIONAL)",
        "background": "path/to/step-background.sh (OPTIONAL)",
        "verify": "path/to/step-verify.sh (OPTIONAL — exit 0 = pass)"
      }
    ],

    "finish": {
      "title": "string (OPTIONAL)",
      "text": "path/to/finish.md (REQUIRED if finish present)",
      "foreground": "path/to/finish-foreground.sh (OPTIONAL)",
      "background": "path/to/finish-background.sh (OPTIONAL)"
    },

    "assets": {
      "host01": [
        {
          "file": "path/relative/to/assets/dir (REQUIRED — supports globs)",
          "target": "absolute-or-tilde/dir (REQUIRED)",
          "chmod": "+x or +w (OPTIONAL string)"
        }
      ]
    }
  },

  "backend": {
    "imageid": "ubuntu | kubernetes-kubeadm-1node | kubernetes-kubeadm-2nodes (REQUIRED)"
  },

  "interface": {
    "layout": "ide (OPTIONAL — omit for default terminal-only layout)"
  }
}
```

### Minimal valid scenario (`ubuntu-simple/index.json`)

```json
{
  "title": "Ubuntu simple",
  "backend": { "imageid": "ubuntu" }
}
```

### Our standard Docker-coda scenario template

```json
{
  "title": "S0.1.1 — It Works on My Laptop, Not on the Server",
  "description": "Short description shown in the curriculum tree.",
  "details": {
    "intro": {
      "text": "intro.md",
      "background": "setup.sh"
    },
    "steps": [
      {
        "title": "Step 1 title",
        "text": "step1/text.md",
        "verify": "step1/verify.sh"
      },
      {
        "title": "Step 2 title",
        "text": "step2/text.md",
        "verify": "step2/verify.sh"
      }
    ],
    "finish": {
      "text": "finish.md"
    }
  },
  "backend": {
    "imageid": "ubuntu"
  }
}
```

---

## 4. Directory Structure — When to Use Flat vs Nested

Two layouts are supported. Pick based on what each step needs.

### Flat layout — for steps that only have text

```
scenario-name/
├── index.json
├── intro.md
├── step1.md
├── step2.md
├── step3.md
└── finish.md
```

Used in: `ubuntu-custom-content/`, `code-snippets/`, `code-actions/`, `kubernetes-1node/`,
`kubernetes-volumes/`, `network-traffic/`.

`index.json` reference:

```json
"steps": [
  { "title": "Step 1", "text": "step1.md" },
  { "title": "Step 2", "text": "step2.md" }
]
```

### Nested layout — for steps that have verify.sh / foreground / background scripts

```
scenario-name/
├── index.json
├── intro.md
├── setup.sh                  <-- referenced as "intro.background"
├── step1/
│   ├── text.md
│   └── verify.sh
├── step2/
│   ├── text.md
│   ├── verify.sh
│   ├── foreground.sh         <-- optional
│   └── background.sh         <-- optional
└── finish.md
```

Used in: `foreground-background-scripts-multi-step/`, `kubernetes-2node-multi-step-verification/`,
`learning-linux/linux-files-introduction/`.

`index.json` reference:

```json
"steps": [
  {
    "title": "Step 1",
    "text": "step1/text.md",
    "verify": "step1/verify.sh"
  },
  {
    "title": "Step 2",
    "text": "step2/text.md",
    "verify": "step2/verify.sh"
  }
]
```

### Our convention

**All Docker-coda scenarios use the nested layout.** Every step needs a `verify.sh` (we validate the
end state at every step), so nested is the natural choice. Module directories on disk exist purely
for organization — there is no `structure.json` inside module directories (KillerKoda rejects
three-tier nesting; see Section 7 below).

---

## 5. `{{...}}` Markers — Complete Reference

Verified by grepping every step text file in the official repo. **These are the ONLY markers that
work in Killercoda.** Do NOT use `{{open}}`, `{{test}}`, `{{hint}}` — those are Katacoda-era and do
nothing.

### 5.1 `{{exec}}` — click to run

Turns a code block into a clickable button that runs the code in the learner's terminal.

**Inline (single-line):**

```markdown
Run `ls -lh`{{exec}}
```

**Multiline:**

```markdown
Run both commands:

\`\`\`bash uname -r pwd \`\`\`{{exec}}
```

**CRITICAL:** the marker is on the SAME LINE as the closing triple-backticks. NOT on its own line
below.

### 5.2 `{{exec interrupt}}` — send Ctrl+c first, then run

Use this when a previous `{{exec}}` is still running a blocking command (like `sleep 1d` or a
foreground web server) and you want to interrupt it before running the next command.

```markdown
Run a blocking command: `sleep 1d`{{exec}}

End it and run another: `whoami`{{exec interrupt}}

Or end a multiline block: \`\`\`bash uname -r whoami \`\`\`{{exec interrupt}}
```

### 5.3 `{{copy}}` — copy to clipboard (does NOT run)

For code you want the learner to paste somewhere else (like into a config file they're editing).

```markdown
\`\`\`bash uname -r pwd \`\`\`{{copy}}
```

### 5.4 `{{}}` — disable the default copy-on-click

By default, single-line inline code like `` `apt update` `` copies to clipboard when clicked. Use
`{{}}` to disable this.

```markdown
`copying disabled`{{}}
```

### 5.5 `{{TRAFFIC_HOST1_<PORT>}}` — clickable URL to an exposed port

Renders as a clickable link to the learner's exposed port. Use for any web service the learner runs
in a container.

```markdown
Now access Nginx:

[ACCESS NGINX]({{TRAFFIC_HOST1_80}})
```

`<PORT>` is the integer port number (80, 9090, 30080, etc.).

### 5.6 `{{TRAFFIC_SELECTOR}}` — port-selector page

Renders as a clickable link to a Killercoda page that lists all exposed ports.

```markdown
[ACCESS PORTS]({{TRAFFIC_SELECTOR}})
```

### 5.7 What does NOT exist

| Marker       | Status                                                        |
| ------------ | ------------------------------------------------------------- |
| `{{open}}`   | Does NOT exist in Killercoda (Katacoda-era)                   |
| `{{test}}`   | Does NOT exist                                                |
| `{{hint}}`   | Does NOT exist                                                |
| `{{verify}}` | Does NOT exist (use `verify.sh` in index.json instead)        |
| `{{setup}}`  | Does NOT exist (use `intro.background` in index.json instead) |

---

## 6. `setup.sh` Conventions — What to Do and What NOT to Do

`setup.sh` is wired via `intro.background` in `index.json`. It runs in the learner's Ubuntu env,
with CWD = `/root/`, BEFORE the learner sees step 1. Output (stdout/stderr) goes to
`/var/log/killercoda` (debugging hint: `cat /var/log/killercoda` if setup seems to fail silently).

### What `setup.sh` CAN do

- Pull Docker images: `docker pull nginx:alpine`
- Create containers the learner will inspect: `docker run -d --name observer-nginx nginx:alpine`
- Clean up prior state: `docker rm -f leftover-container`
- Write files with absolute paths: `cat > /root/app.py <<'EOF' ... EOF`
- Install packages: `apt-get update && apt-get install -y jq`

### What `setup.sh` CANNOT do

- Reference `$(dirname "$0")` or `$SCENARIO_DIR` — the scenario repo isn't mounted
- Reference `assets/app.py` or any path inside the scenario directory
- Read `intro.md`, `step1/text.md`, etc. — these files don't exist on the learner's machine

### When to use `setup.sh` vs the `assets` block

| Use case                                                              | Mechanism                                                                           |
| --------------------------------------------------------------------- | ----------------------------------------------------------------------------------- |
| Static file (app.py, Dockerfile, config.yaml)                         | **`assets` block in `index.json`** — preferred; cleaner, no shell quoting headaches |
| Dynamic file generated by setup logic (random token, timestamped log) | **`setup.sh` writes to absolute path** like `/root/dynamic-config.yaml`             |
| Pre-pull a Docker image so step 1 doesn't hang                        | **`setup.sh` runs `docker pull ...`**                                               |
| Create containers the learner will inspect (pre-broken scenarios)     | **`setup.sh` runs `docker run ...`** with specific names/labels                     |
| Install a package not in the base image                               | **`setup.sh` runs `apt-get install -y ...`**                                        |

### Best-practice `setup.sh` template

```bash
#!/bin/bash
# setup.sh — wired via "intro": {"background": "setup.sh"} in index.json
# Runs in /root/ (CWD). Scenario repo dir is NOT mounted — use ABSOLUTE paths.
# Logs go to /var/log/killercoda.

set -e

# Check Docker is available
if ! command -v docker >/dev/null 2>&1; then
  echo "FAIL: docker is not installed." >&2
  exit 1
fi

# Pre-pull images so step 1 doesn't hang on download
docker pull nginx:alpine >/dev/null 2>&1 || true
docker pull python:3.11-slim >/dev/null 2>&1 || true

# Clean up prior state from previous scenario runs
docker rm -f my-nginx my-redis my-app 2>/dev/null || true

# (Optional) Signal completion to a foreground script if you have one
# touch /tmp/setup-done

exit 0
```

---

## 7. `structure.json` — The Curriculum Index

### Two-tier hierarchy (KillerKoda rejects three tiers)

1. **Root `structure.json`** — lists the 8 levels
2. **Per-Level `structure.json`** — lists scenarios directly (NOT modules)

KillerKoda error if you use three tiers: `referenced directory is not a scenario`.

### Root `structure.json`

```json
{
  "title": "Docker — From Absolute Beginner to Master",
  "description": "A guided, scenario-driven learning curriculum.",
  "items": [
    { "path": "level-0-absolute-beginner", "title": "Level 0 — Absolute Beginner" },
    { "path": "level-1-foundations", "title": "Level 1 — Foundations" },
    { "path": "level-2-comfortable", "title": "Level 2 — Comfortable User" },
    { "path": "level-3-intermediate", "title": "Level 3 — Intermediate Engineer" },
    { "path": "level-4-advanced", "title": "Level 4 — Advanced Engineer" },
    { "path": "level-5-professional", "title": "Level 5 — Professional" },
    { "path": "level-6-expert", "title": "Level 6 — Expert" },
    { "path": "level-7-master", "title": "Level 7 — Master" }
  ]
}
```

### Per-Level `structure.json`

```json
{
  "title": "Level 0 — Absolute Beginner",
  "description": "First contact with Docker.",
  "items": [
    {
      "path": "M0.1-works-on-my-machine/S0.1.1-it-works-on-my-laptop",
      "title": "S0.1.1 — It Works on My Laptop, Not on the Server"
    },
    { "path": "M0.2-first-container/S0.2.1-run-hello-world", "title": "S0.2.1 — Run Hello World" },
    {
      "path": "M0.2-first-container/S0.2.2-run-in-background",
      "title": "S0.2.2 — Run a Container in the Background"
    },
    {
      "path": "M0.3-observe-running/S0.3.1-whats-running",
      "title": "S0.3.1 — What's Running on This Machine?"
    },
    {
      "path": "M0.3-observe-running/S0.3.2-what-did-it-do-logs",
      "title": "S0.3.2 — What Did That Container Just Do? (logs)"
    },
    {
      "path": "M0.4-cleanup/S0.4.1-machine-full-of-junk",
      "title": "S0.4.1 — The Machine is Full of Junk, Clean It Up (Capstone)"
    }
  ]
}
```

### Module directories on disk

Module directories (`M0.1-works-on-my-machine/`, `M0.2-first-container/`, etc.) exist on disk for
organization only. They do NOT have their own `structure.json`. The `path` field in the level's
`structure.json` uses nested paths like `M0.1-works-on-my-machine/S0.1.1-it-works-on-my-laptop` to
point at scenarios inside module directories.

---

## 8. Per-Step `verify.sh` Conventions

`verify.sh` lives inside each step's directory: `step1/verify.sh`, `step2/verify.sh`, etc.
Referenced from `steps[].verify` in `index.json`.

### Rules

- Exit code 0 = pass
- Exit code non-zero = fail
- stdout is shown to the learner as feedback
- Must complete in under 10 seconds (Killercoda timeout)
- Must be safe to re-run (idempotent)
- Must check the END STATE of the system, not whether a particular command was run

### Patterns seen in the official repo

**Check file exists** (`verification/verify.sh`):

```bash
#!/bin/bash
stat /etc/panda
```

**Check file does NOT exist** (`learning-linux/linux-files-introduction/step3/verify.sh`):

```bash
#!/bin/bash
if stat /var/dont-need-this.png; then exit 1; fi
```

**Check Kubernetes resource exists** (`kubernetes-2node-multi-step-verification/step1/verify.sh`):

```bash
kubectl get pod my-pod
```

### Anti-patterns to avoid

- ❌ Marker files (`touch /root/.step1-observed` then check the marker exists). This only proves the
  learner ran `touch`, not that they understood the task. **If you can't verify the end state
  automatically, omit `verify` from that step entirely** — let the learner click "Next" without a
  check. The failure they observed IS the lesson; there's nothing to verify afterward.
- ❌ Long-running checks (over 10 seconds)
- ❌ Checks that depend on a specific command being in the shell history
- ❌ Checks that modify the learner's environment

### When to omit `verify` from a step

Not every step needs a `verify.sh`. In `index.json`, the `verify` field is OPTIONAL. Omit it when:

1. **Observation steps** — the step asks the learner to "run X and watch what happens". The
   observation is the lesson; there's no system-state change to verify afterward. Example: "Run
   `python3 app.py` and see it fail because the host Python is too old."
2. **Conceptual steps** — the step is pure explanation with no command for the learner to run.
   Example: a step that walks through "What Docker Just Did" with diagrams and prose.
3. **Reading steps** — the step asks the learner to read a file or inspect output, with no action
   required.

When `verify` is omitted, Killercoda shows no "Check" button on that step — the learner just clicks
"Next" when they're ready.

```json
"steps": [
  {
    "title": "Try to Run Ravi's App on This Machine",
    "text": "step1/text.md"
    // No "verify" field — observation step, no auto-verify possible
  },
  {
    "title": "Run the Same App Inside Docker",
    "text": "step2/text.md",
    "verify": "step2/verify.sh"
  }
]
```

### When verify IS appropriate

Use `verify.sh` when the step produces a checkable end state:

- File created/modified: `if [ ! -f "/root/app.py" ]; then exit 1; fi`
- Docker image built: `if ! docker image inspect ravis-app >/dev/null; then exit 1; fi`
- Container running:
  `if ! docker ps --filter "name=my-nginx" --format '{{.Status}}' | grep -q "Up"; then exit 1; fi`
- Container exited with specific code:
  `EXIT_CODE=$(docker inspect -f '{{.State.ExitCode}}' my-app); [ "$EXIT_CODE" = "0" ] || exit 1`
- Image produces expected output:
  `OUTPUT=$(docker run --rm ravis-app); echo "$OUTPUT" | grep -q "Welcome to the home page." || exit 1`
- Docker network exists: `docker network inspect my-net >/dev/null || exit 1`
- Container can reach another container by name:
  `docker exec web-app ping -c 1 redis-db >/dev/null || exit 1`

### Best-practice verify.sh template

```bash
#!/bin/bash
# step1/verify.sh — verify the learner completed step 1's task.
# Checks the END STATE, not the command history.

set -e

# Check the expected artifact exists
if [ ! -f "/root/app.py" ]; then
  echo "FAIL: /root/app.py is missing."
  echo "      Click the {{exec}} button that creates app.py."
  exit 1
fi

# Check the artifact has the expected content
if ! grep -q "def handle_request" /root/app.py; then
  echo "FAIL: /root/app.py exists but doesn't look like Ravi's script."
  exit 1
fi

# Check the Docker image was built and produces correct output
if ! docker image inspect ravis-app >/dev/null 2>&1; then
  echo "FAIL: The image 'ravis-app' doesn't exist."
  echo "      Run: docker build -t ravis-app ."
  exit 1
fi

OUTPUT=$(docker run --rm ravis-app 2>&1 || true)
if ! echo "$OUTPUT" | grep -q "Welcome to the home page."; then
  echo "FAIL: Running the image did not produce the expected output."
  exit 1
fi

echo "PASS: Image built from python:3.11-slim, runs, and prints Ravi's expected output."
exit 0
```

---

## 9. Foreground vs Background Scripts (Advanced)

For most scenarios, you only need `intro.background` (= `setup.sh`). But some scenarios need
per-step scripts. Here's the full model.

### `intro.foreground` and `intro.background`

When the scenario starts:

1. `intro.background` runs asynchronously (long-running OK; logs go to `/var/log/killercoda`)
2. `intro.foreground` runs concurrently; the learner sees its output in the terminal
3. When `intro.foreground` exits, the learner gets control of the terminal

Canonical pattern: `background.sh` does the slow setup work, signals completion via a flag file;
`foreground.sh` waits for the flag, then exits to hand control to the learner.

```bash
# background.sh (slow work, hidden from learner)
sleep 5
touch /tmp/finished

# foreground.sh (visible to learner, waits for background)
echo "Installing scenario..."
while [ ! -f /tmp/finished ]; do sleep 1; done
echo DONE
```

### Per-step `foreground` / `background` / `verify`

Each step can have its own `foreground.sh`, `background.sh`, and `verify.sh`:

```json
"steps": [
  {
    "title": "Step1",
    "text": "step1/text.md",
    "foreground": "step1/foreground.sh",
    "background": "step1/background.sh",
    "verify": "step1/verify.sh"
  }
]
```

- `background.sh` runs when the learner enters the step (asynchronous)
- `foreground.sh` runs when the learner enters the step (visible)
- `verify.sh` runs when the learner clicks "Check"

Per-step `background` scripts use distinct flag files to avoid collisions: `/tmp/background0` for
intro, `/tmp/background1` for step 1, etc.

### When to use per-step scripts

- **Per-step background** — when each step needs to provision something (a container, a file) just
  before the learner sees it
- **Per-step foreground** — when you want to show the learner setup output as they enter the step
- **Per-step verify** — almost always (every step in our curriculum has a `verify.sh`)

For Level 0-3 scenarios: `intro.background` (setup.sh) + per-step `verify.sh` is enough. No per-step
foreground/background needed.

For Level 4+ scenarios that simulate pre-broken environments: consider per-step `background.sh` that
deliberately introduces a failure just before the learner sees the step.

---

## 10. Markdown Patterns for Step Text

### Code blocks with `{{exec}}`

```markdown
Run this:

\`\`\`bash uname -r pwd \`\`\`{{exec}}
```

### Inline code with `{{exec}}`

```markdown
Run `ls -lh`{{exec}} to list files.
```

### Language hints

```markdown
\`\`\`yaml apiVersion: v1 kind: Pod \`\`\`

\`\`\`text plain text (no syntax highlighting) \`\`\`

\`\`\`yaml{2,5,6}

# highlights lines 2, 5, 6

\`\`\`

\`\`\`json{6-9}

# highlights lines 6 through 9 (inclusive range)

\`\`\`
```

### Collapsible solutions (HTML `<details>`)

```markdown
Create a namespace named `flower`.

<details><summary>Tip</summary>

\`\`\`plain kubectl create -h \`\`\`{{exec}}

</details>

<details><summary>Solution</summary>

\`\`\`plain kubectl create namespace flower \`\`\`{{exec}}

</details>
```

### Quote-block callouts

```markdown
> Services need to run on all interfaces (like 0.0.0.0) and not just localhost. Services need to be
> accessible via HTTP and **not** HTTPS.
```

Renders as a colored callout block.

### Link to an exposed port

```markdown
[ACCESS NGINX]({{TRAFFIC_HOST1_80}})
```

### Generate a port URL from a shell script

A file `/etc/killercoda/host` exists at runtime in the learner env, containing a URL template with
the literal string `PORT`. Sed-substitute to produce a clickable URL:

```bash
sed 's/PORT/80/g' /etc/killercoda/host
```

### Images (for display only — NOT for provisioning)

```markdown
![Alt text](./image2.png) <img src="./image3.png" width="100px">
```

Image paths are relative to the `.md` file. This is SEPARATE from the `assets` block (which
provisions files to the learner's filesystem).

---

## 11. Common Mistakes (the ones we already made)

| #   | Mistake                                                                                   | Symptom                                                           | Fix                                                                                                                                                                                                                                                                                                                                     |
| --- | ----------------------------------------------------------------------------------------- | ----------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 1   | Forgot `backend.imageid`                                                                  | `imageId unknown` error                                           | Add `"backend": {"imageid": "ubuntu"}`                                                                                                                                                                                                                                                                                                  |
| 2   | Used three-tier `structure.json`                                                          | `referenced directory is not a scenario`                          | Flatten to two tiers; per-level `structure.json` lists scenarios directly with nested paths                                                                                                                                                                                                                                             |
| 3   | Wrote `{{exec}}` on its own line below the closing fence                                  | Click-to-run button doesn't appear                                | Put `{{exec}}` ON the closing fence line: ` ```{{exec}} `                                                                                                                                                                                                                                                                               |
| 4   | Used `intro.setup` instead of `intro.background`                                          | setup.sh never runs                                               | Wire setup via `"intro": {"background": "setup.sh"}`                                                                                                                                                                                                                                                                                    |
| 5   | Referenced `assets/app.py` in step text                                                   | `python3: can't open file '/root/assets/app.py'`                  | Use the `assets` block to provision files to `/root/`, then reference them as `app.py` (relative)                                                                                                                                                                                                                                       |
| 6   | Used `host1` instead of `host01` in assets block                                          | Files not provisioned to learner env                              | Use exactly `host01`                                                                                                                                                                                                                                                                                                                    |
| 7   | Used `filesystem/` directory                                                              | Not a Killercoda concept (Katacoda-era)                           | Don't use `filesystem/`. Use the `assets` block instead                                                                                                                                                                                                                                                                                 |
| 8   | Used `{{open}}`, `{{test}}`, `{{hint}}`                                                   | No effect                                                         | These markers don't exist in Killercoda. Use `{{exec}}`, `{{copy}}`, `{{}}`, `{{exec interrupt}}`                                                                                                                                                                                                                                       |
| 9   | `setup.sh` referenced `$(dirname "$0")`                                                   | Setup fails — scenario dir not mounted                            | Use absolute paths (`/root/...`, `/tmp/...`) in setup.sh                                                                                                                                                                                                                                                                                |
| 10  | `verify.sh` used marker files (`touch /root/.step1-observed`) to verify observation steps | Learner could pass by just running `touch` without doing the task | Omit `verify` from the step entirely. For observation steps where no system-state change exists, there's nothing to check — let the learner click "Next" when ready. Use `verify.sh` only when the step produces a checkable end state (image built, container running, file created). See Section 8 "When to omit verify from a step". |

---

## 12. Reference Scenario — The Template to Copy

The `learning-linux/linux-files-introduction/` example in the official repo is the closest match to
our Docker-coda use case. It uses:

- Nested step directories (`step1/text.md`, `step1/verify.sh`)
- `intro.background` wired to `setup.sh`
- `setup.sh` that creates files with absolute paths
- Per-step `verify.sh` that checks end state
- `finish.md` for the post-completion summary

Use it as the reference template for all new scenarios.

```
learning-linux/linux-files-introduction/
├── index.json
├── intro.md
├── setup.sh
├── step1/
│   ├── text.md
│   └── verify.sh
├── step2/
│   ├── text.md
│   └── verify.sh
├── step3/
│   ├── text.md
│   └── verify.sh
└── finish.md
```

---

## 13. Decision Tree — How to Provision a File

```
Does the learner need a file?
├── No → don't provision anything
└── Yes
    ├── Is the file static (same content every run)?
    │   ├── Yes → use the assets block in index.json
    │   │       {"assets": {"host01": [{"file": "app.py", "target": "/root", "chmod": "+w"}]}}
    │   │       (put app.py in scenario's assets/ directory)
    │   └── No → write it in setup.sh with absolute path
    │           cat > /root/dynamic-config.yaml <<'EOF'
    │           ...
    │           EOF
    └── Is the file content part of what the learner should learn?
        ├── Yes → embed it in step text as a {{exec}} heredoc
        │       (learner clicks to create the file themselves)
        └── No → use the assets block (learner doesn't need to see the content)
```

---

## 14. Source Repos for Verification

| Source                                       | URL                                                      | Use                                                                     |
| -------------------------------------------- | -------------------------------------------------------- | ----------------------------------------------------------------------- |
| Official Killercoda scenario-examples        | https://github.com/killercoda/scenario-examples          | The canonical reference. 19 examples covering every pattern.            |
| Local clone of above                         | `/home/z/my-project/repos/killercoda-scenario-examples/` | Use this for grepping patterns.                                         |
| Official Killercoda creator docs             | https://killercoda.com/creators                          | High-level docs (less detailed than the repo examples).                 |
| Official Killercoda scenario-examples-groups | https://github.com/killercoda/scenario-examples-groups   | How to group scenarios into courses (we use `structure.json` for this). |
| Our worklog                                  | `/home/z/my-project/worklog.md`                          | Research notes from Tasks 3-A and 4-A.                                  |

---

## 15. Change Log

| Date       | Change                                                                                                       | Commit    |
| ---------- | ------------------------------------------------------------------------------------------------------------ | --------- |
| 2026-09-25 | Initial version, based on Task 4-A analysis of official killercoda/scenario-examples repo (commit `3d03034`) | Phase 2.6 |

---

## 16. Next Steps for the Curriculum

Based on this reference, the existing Level 0 scenarios follow these conventions:

1. **Static file provisioning** — `setup.sh` writes static files (like `app.py`, `Dockerfile`)
   directly to `/root/` with absolute paths. Step text just tells the learner to run commands
   against these files — no `cat <<EOF` heredocs in markdown.
2. **`{{exec}}` marker placement** — every `{{exec}}` is on the closing ` ``` ` fence line (verified
   by audit).
3. **`setup.sh` paths** — only absolute paths (`/root/...`, `/tmp/...`); no `$(dirname "$0")` or
   `assets/` references.
4. **`verify.sh` only when end state exists** — observation steps (no system-state change to verify)
   omit `verify` entirely. Steps that produce a checkable artifact (image built, container running,
   file created) use `verify.sh` with end-state checks.

Future Level 1+ scenarios follow the `learning-linux/linux-files-introduction/` template structure:
nested step directories (`step1/text.md`, `step1/verify.sh`), `intro.background` wired to
`setup.sh`, `assets` block when needed for static files.
