# Docker — From Absolute Beginner to Master

## Curriculum Architecture (Phase 1)

> **Implementation status:** this document describes the 74-scenario target. The repository
> currently registers 67 scenarios across all 8 levels; the seven absent planned IDs are listed in
> [`SCENARIO_ROADMAP.md`](./SCENARIO_ROADMAP.md).

> A guided, scenario-driven learning system that takes a complete beginner to professional-grade
> Docker engineering — not by memorizing commands, but by solving realistic engineering problems.

---

## 1. Vision

Most Docker tutorials fail in two ways.

The first failure is command tourism. They walk you through `docker run`, `docker ps`,
`docker build`, `docker-compose up`, and call it education. The learner ends up with a list of
memorized commands and zero ability to handle a real engineering situation that does not appear in
the cheat sheet.

The second failure is theory dumping. They explain what a container is, what a namespace is, what
cgroups are, before the learner has ever felt the need for any of those things. The learner is told
the answer to a question they have not yet asked.

This curriculum does the opposite.

Every scenario drops the learner into a small, realistic engineering situation. The concept becomes
necessary because the learner cannot complete the mission without it. The concept is taught at the
exact moment it becomes useful — never before, never after.

The mentor voice is a senior engineer sitting next to a junior. The senior does not lecture. The
senior gives the junior a problem, watches them try, lets them observe the result, introduces the
concept only when it becomes necessary, and then asks the junior to explain what they think
happened.

The end state is not "I know many Docker commands." The end state is "Give me an unfamiliar
containerized system that is misbehaving, and I know how to approach it."

---

## 2. Curriculum Architecture at a Glance

Eight levels. Each level has a clear character. Each level depends on the previous one.

| Level     | Name                  | Character                                  | Modules | Scenarios | Rough Time     |
| --------- | --------------------- | ------------------------------------------ | ------- | --------- | -------------- |
| 0         | Absolute Beginner     | First contact, build mental model          | 4       | 6         | 2–3 hrs        |
| 1         | Foundations           | Core concepts through small problems       | 6       | 10        | 4–6 hrs        |
| 2         | Comfortable User      | Combine concepts, less hand-holding        | 5       | 9         | 4–6 hrs        |
| 3         | Intermediate Engineer | Debugging, security, performance, networks | 8       | 14        | 8–12 hrs       |
| 4         | Advanced Engineer     | Realistic broken-system scenarios          | 7       | 12        | 8–12 hrs       |
| 5         | Professional          | Production thinking, reliability, ops      | 8       | 14        | 10–15 hrs      |
| 6         | Expert                | Incomplete info, investigate, diagnose     | 6       | 8         | 6–10 hrs       |
| 7         | Master                | Open-ended capstone, engineering judgment  | 1       | 1 (large) | 8–15 hrs       |
| **Total** |                       |                                            | **45**  | **74**    | **~50–80 hrs** |

The learner does not have to finish all 74 scenarios. Each level has a clear "graduation signal" — a
capstone-style scenario for that level that proves the learner can do work at that level. Once they
pass the level capstone, they can move on.

---

## 3. Skill Dependency Map

Skills are layered. Each layer cannot be skipped.

```
Layer 1 — Existence
    What is a container? Run one. Stop one. Remove one.
        |
Layer 2 — Interaction
    Pull images. Run with options. Look inside. Talk to running containers.
        |
Layer 3 — Persistence
    Volumes, bind mounts, port mapping, env vars.
        |
Layer 4 — Authoring
    Write Dockerfile. Build images. Layer caching. Multi-stage builds.
        |
Layer 5 — Orchestration (single host)
    docker-compose. Multi-container apps. Custom networks. Service discovery.
        |
Layer 6 — Engineering Discipline
    Resource limits. Security (users, caps). Logging. Health checks. Observability.
        |
Layer 7 — Failure Reasoning
    Debug broken deployments. OOM kills. Permission denied. Network isolation. Volume corruption.
        |
Layer 8 — Production Maturity
    Image hardening. Secrets. Zero-downtime deploys. Rollback. CI/CD. Cost optimization.
        |
Layer 9 — Investigation
    Incomplete info. Symptoms without causes. Cascading failures. Time pressure.
        |
Layer 10 — Engineering Judgment
    Open-ended design. Multiple valid solutions. Trade-offs. Architecture decisions.
```

A learner at level N has mastered layers 1..N. A learner at level 7 has mastered all 10 layers.

### Dependency Graph (Conceptual)

```
                    [run/stop/rm]
                          |
                 [pull/tag/images]
                          |
                  [exec/logs/inspect]
                          |
                  [volumes/ports/env]
                          |
                  [Dockerfile/build]
                          |
                  [compose/networks]
                          |
        [resource limits] [security] [logging] [health checks]
                          |
        [broken deploy] [OOM] [perms] [net isolation] [volume corrupt]
                          |
        [hardening] [secrets] [zero-downtime] [rollback] [CI/CD]
                          |
        [incident response] [incomplete info] [cascading failure]
                          |
                  [open-ended capstone]
```

---

## 4. Beginner → Master Progression

**Level 0 graduate — Absolute Beginner** Can explain why Docker exists, run a container, stop it,
remove it. Knows what an image is at a conceptual level. Is not afraid of the terminal.

**Level 1 graduate — Foundations** Can pull images, run containers with custom names, ports, and env
vars. Can exec into a container, read logs, and inspect a container's state. Understands the
difference between an image and a container.

**Level 2 graduate — Comfortable User** Can write a Dockerfile for a simple application, build it,
and run it. Can use docker-compose to run a multi-container application with a custom network.
Understands the layered filesystem at a working level.

**Level 3 graduate — Intermediate Engineer** Can debug a misbehaving container using inspect, logs,
exec, and top. Can set CPU and memory limits. Can run containers as non-root. Can choose the right
network driver. Can build small production-quality images with multi-stage builds.

**Level 4 graduate — Advanced Engineer** Can diagnose and recover from broken deployments,
permission issues, network isolation failures, OOM kills, volume corruption, and compose
misconfigurations. Has internalized that engineering is mostly about understanding failure.

**Level 5 graduate — Professional** Can design a containerized service for production: health
checks, restart policies, proper logging, non-root user, distroless image, secrets handled
correctly, zero-downtime deploy strategy, rollback plan. Can integrate Docker into a CI/CD pipeline.

**Level 6 graduate — Expert** Can take an unfamiliar misbehaving containerized system, with
incomplete information, and diagnose the root cause. Does not need step-by-step guidance. Can reason
about cascading failures, intermittent issues, and performance degradation.

**Level 7 graduate — Master** Can take a vague business requirement ("we need to deploy this small
web app, it should be reliable, secure, observable, and easy for developers to update"), design the
architecture, implement it, test it, intentionally break it, recover it, and explain every decision
along the way.

---

## 5. Module Structure

This section lists every module across all 8 levels.

Each module card contains:

- Module ID, Name
- Learning objective (one sentence)
- Prerequisites (modules that must come first)
- Concepts introduced
- Scenario count
- Scenario list (titles only — full scenarios come in Phase 2)
- Testing types used in this module

---

### Level 0 — Absolute Beginner

#### M0.1 — The "Works on My Machine" Problem

- **Objective**: Feel the pain Docker was invented to solve.
- **Prerequisites**: None.
- **Concepts introduced**: Why Docker exists, what a container is conceptually, isolation vs
  virtualization.
- **Scenarios (1)**:
  - S0.1.1 — "It Works on My Laptop, Not on the Server"
- **Tests**: Type 1 (Knowledge check), Type 2 (Guided task)

#### M0.2 — Your First Container

- **Objective**: Run your first container and observe what happens.
- **Prerequisites**: M0.1.
- **Concepts introduced**: `docker run`, image vs container at runtime, foreground vs detached.
- **Scenarios (2)**:
  - S0.2.1 — "Run Hello World"
  - S0.2.2 — "Run a Container in the Background"
- **Tests**: Type 2 (Guided task)

#### M0.3 — Looking at What's Running

- **Objective**: Observe and inspect running and stopped containers.
- **Prerequisites**: M0.2.
- **Concepts introduced**: `docker ps`, `docker ps -a`, `docker logs`, `docker inspect` (light
  usage).
- **Scenarios (2)**:
  - S0.3.1 — "What's Running on This Machine?"
  - S0.3.2 — "What Did That Container Just Do? (logs)"
- **Tests**: Type 2 (Guided task), Type 1 (Knowledge check)

#### M0.4 — Cleaning Up

- **Objective**: Stop and remove containers and images.
- **Prerequisites**: M0.3.
- **Concepts introduced**: `docker stop`, `docker rm`, `docker images`, `docker rmi`,
  `docker system prune`.
- **Scenarios (1)**:
  - S0.4.1 — "The Machine is Full of Junk, Clean It Up"
- **Tests**: Type 2 (Guided task)

**Level 0 Capstone**: S0.4.1 is also the level capstone — learner must demonstrate they can run a
container, observe it, stop it, and clean up, all without step-by-step commands.

---

### Level 1 — Foundations

#### M1.1 — Images and Containers — The Photograph vs The Running Photo

- **Objective**: Build a precise mental model of image vs container.
- **Prerequisites**: Level 0.
- **Concepts introduced**: Image layers, writable container layer, copy-on-write.
- **Scenarios (2)**:
  - S1.1.1 — "Where Did That File Come From? (image contents)"
  - S1.1.2 — "I Changed a File in the Container — Is It Saved?"
- **Tests**: Type 1 (Knowledge check), Type 2 (Guided task)

#### M1.2 — Pulling Images, Tags, and Registries

- **Objective**: Understand registries, tags, and how Docker finds images.
- **Prerequisites**: M1.1.
- **Concepts introduced**: Docker Hub, registries, tags, `latest` is a lie, digest, `docker pull`,
  `docker image ls`.
- **Scenarios (2)**:
  - S1.2.1 — "Why Did `docker pull nginx` Pull a Different Image Than Last Month?"
  - S1.2.2 — "Pin the Image by Digest, Not by Tag"
- **Tests**: Type 1, Type 2

#### M1.3 — Running Containers with Options

- **Objective**: Run containers with custom name, detached mode, env vars, restart policy.
- **Prerequisites**: M1.2.
- **Concepts introduced**: `--name`, `-d`, `-e`, `--restart`, `--rm`.
- **Scenarios (2)**:
  - S1.3.1 — "Give Your Container a Name You Can Remember"
  - S1.3.2 — "Pass Configuration Without Rebuilding the Image"
- **Tests**: Type 2

#### M1.4 — Talking to a Running Container

- **Objective**: Exec into a container, read logs, inspect state.
- **Prerequisites**: M1.3.
- **Concepts introduced**: `docker exec`, `docker logs` (follow, tail), `docker inspect`,
  `docker top`.
- **Scenarios (1)**:
  - S1.4.1 — "The App Is Acting Weird, Get Inside and Look"
- **Tests**: Type 2, Type 3 (Troubleshooting)

#### M1.5 — Saving Data When Containers Die

- **Objective**: Understand container filesystem is ephemeral; use volumes for persistence.
- **Prerequisites**: M1.4.
- **Concepts introduced**: Ephemeral filesystem, named volumes, `docker volume`.
- **Scenarios (2)**:
  - S1.5.1 — "I Restarted the Container and My Data Is Gone"
  - S1.5.2 — "Use a Volume So Data Survives"
- **Tests**: Type 3 (Troubleshooting), Type 2

#### M1.6 — Reaching a Container From Outside

- **Objective**: Map container ports to host ports.
- **Prerequisites**: M1.5.
- **Concepts introduced**: Port mapping, `-p`, EXPOSE vs published ports, host/port collision.
- **Scenarios (1)**:
  - S1.6.1 — "I Can Reach It From Inside but Not From My Browser"
- **Tests**: Type 3 (Troubleshooting)

**Level 1 Capstone**: S1.6.1.

---

### Level 2 — Comfortable User

#### M2.1 — Building Your Own Image

- **Objective**: Write a Dockerfile and build an image.
- **Prerequisites**: Level 1.
- **Concepts introduced**: Dockerfile syntax (FROM, RUN, COPY, CMD, ENTRYPOINT), `docker build`,
  `docker tag`.
- **Scenarios (2)**:
  - S2.1.1 — "Package a Python App Into an Image"
  - S2.1.2 — "CMD vs ENTRYPOINT — Which One When?"
- **Tests**: Type 2

#### M2.2 — Layered Filesystem and Build Cache

- **Objective**: Understand layers, cache hits/misses, ordering for cache efficiency.
- **Prerequisites**: M2.1.
- **Concepts introduced**: Image layers, build cache, cache invalidation, `.dockerignore`.
- **Scenarios (2)**:
  - S2.2.1 — "Why Is My Build So Slow Every Time?"
  - S2.2.2 — "Reorder the Dockerfile for Faster Builds"
- **Tests**: Type 3 (Troubleshooting), Type 4 (Challenge)

#### M2.3 — Configuration via Environment Variables

- **Objective**: Make the same image work in multiple environments via env vars.
- **Prerequisites**: M2.2.
- **Concepts introduced**: `ENV`, `ARG`, runtime `-e`, env_file.
- **Scenarios (1)**:
  - S2.3.1 — "Same Image, Different Config for Dev and Staging"
- **Tests**: Type 2

#### M2.4 — Running Multi-Container Apps

- **Objective**: Use docker-compose to run multi-container applications.
- **Prerequisites**: M2.3.
- **Concepts introduced**: `docker-compose.yml`, services, depends_on, compose CLI.
- **Scenarios (2)**:
  - S2.4.1 — "Run a Web App and a Database Together"
  - S2.4.2 — "Why `depends_on` Is Not Enough (startup order)"
- **Tests**: Type 2, Type 3

#### M2.5 — Containers Talking to Containers

- **Objective**: Use a custom network for container-to-container communication.
- **Prerequisites**: M2.4.
- **Concepts introduced**: Custom bridge networks, DNS-based service discovery, network isolation.
- **Scenarios (2)**:
  - S2.5.1 — "Two Containers on the Default Bridge Can't Talk by Name"
  - S2.5.2 — "Create a Custom Network So They Can"
- **Tests**: Type 3 (Troubleshooting), Type 2

**Level 2 Capstone**: S2.5.2.

---

### Level 3 — Intermediate Engineer

#### M3.1 — Debugging Running Containers

- **Objective**: Use inspect, exec, top, events to debug.
- **Prerequisites**: Level 2.
- **Concepts introduced**: `docker inspect` (deep), `docker top`, `docker events`, `docker stats`,
  `docker diff`.
- **Scenarios (2)**:
  - S3.1.1 — "The Container Is Running but the App Is Unresponsive"
  - S3.1.2 — "What Files Did the Container Change?"
- **Tests**: Type 3, Type 5 (Incident)

#### M3.2 — Logging Strategies and Log Drivers

- **Objective**: Understand logging architecture and drivers.
- **Prerequisites**: M3.1.
- **Concepts introduced**: Log drivers (json-file, local, syslog, journald, none), log rotation, log
  size limits.
- **Scenarios (2)**:
  - S3.2.1 — "The Disk Is Full Because of Container Logs"
  - S3.2.2 — "Forward Container Logs to a File with the Local Driver"
- **Tests**: Type 3, Type 5

#### M3.3 — Resource Limits

- **Objective**: Limit CPU and memory; understand OOM behavior.
- **Prerequisites**: M3.2.
- **Concepts introduced**: `--memory`, `--cpus`, OOM killer, `--memory-swap`, cgroups (light).
- **Scenarios (2)**:
  - S3.3.1 — "One Container Ate All the RAM, Everything Else Crashed"
  - S3.3.2 — "Set Limits So This Doesn't Happen Again"
- **Tests**: Type 3, Type 2

#### M3.4 — Container Security Basics

- **Objective**: Run containers as non-root; drop capabilities.
- **Prerequisites**: M3.3.
- **Concepts introduced**: USER directive, `--user`, Linux capabilities, `--cap-drop`, `--cap-add`,
  `--read-only`, `--security-opt=no-new-privileges`.
- **Scenarios (2)**:
  - S3.4.1 — "Why Is Your Container Running as Root?"
  - S3.4.2 — "Drop Every Capability You Don't Need"
- **Tests**: Type 2, Type 4

#### M3.5 — Networks Deep Dive

- **Objective**: Master bridge, host, none, custom networks, and macvlan.
- **Prerequisites**: M3.4.
- **Concepts introduced**: Default bridge vs custom bridge, host network, none network, macvlan,
  `docker network` commands.
- **Scenarios (2)**:
  - S3.5.1 — "Use Host Networking and Understand the Trade-off"
  - S3.5.2 — "Isolate Two Services on Different Networks"
- **Tests**: Type 4, Type 2

#### M3.6 — Bind Mounts vs Named Volumes

- **Objective**: Choose correctly between bind mounts and named volumes.
- **Prerequisites**: M3.5.
- **Concepts introduced**: Bind mounts (host path), named volumes, when each is appropriate,
  permissions on bind-mounted files.
- **Scenarios (2)**:
  - S3.6.1 — "Bind Mount the Source Code for Live Reload"
  - S3.6.2 — "Why Can't the Container Write to the Bind-Mounted Directory?"
- **Tests**: Type 3, Type 2

#### M3.7 — Multi-Stage Builds

- **Objective**: Build small, secure images with multi-stage builds.
- **Prerequisites**: M3.6.
- **Concepts introduced**: Multi-stage Dockerfile, `AS` keyword, `--from`, builder pattern, scratch
  images.
- **Scenarios (2)**:
  - S3.7.1 — "Your Go Image Is 800MB, Make It 20MB"
  - S3.7.2 — "Build a Static Binary Image from Scratch"
- **Tests**: Type 4

#### M3.8 — Working with Registries

- **Objective**: Tag, push, pull from Docker Hub and a private registry.
- **Prerequisites**: M3.7.
- **Concepts introduced**: `docker tag`, `docker push`, `docker pull`, private registry, registry
  auth.
- **Scenarios (1)**:
  - S3.8.1 — "Run Your Own Private Registry and Push to It"
- **Tests**: Type 2

**Level 3 Capstone**: S3.8.1.

---

### Level 4 — Advanced Engineer (Realistic Failure Scenarios)

#### M4.1 — Broken Deployments

- **Objective**: Diagnose and fix common deployment failures.
- **Prerequisites**: Level 3.
- **Concepts introduced**: Image not found, wrong tag, missing env vars, wrong command.
- **Scenarios (2)**:
  - S4.1.1 — "The Deployment Worked Yesterday and Fails Today (image:latest drift)"
  - S4.1.2 — "The Container Starts and Immediately Exits — Why?"
- **Tests**: Type 3, Type 5

#### M4.2 — Permission Problems in Containers

- **Objective**: Debug and fix permission denied errors inside containers.
- **Prerequisites**: M4.1.
- **Concepts introduced**: UID/GID mismatch on bind mounts, container user vs host user, `chown` on
  bind-mounted files.
- **Scenarios (2)**:
  - S4.2.1 — "The App Can't Write to Its Data Directory"
  - S4.2.2 — "Bind Mount Permissions Hell"
- **Tests**: Type 3, Type 5

#### M4.3 — Network Failures and Isolation Issues

- **Objective**: Debug connectivity issues between containers and to external services.
- **Prerequisites**: M4.2.
- **Concepts introduced**: DNS resolution failures, MTU issues, network namespace isolation, exposed
  ports not published.
- **Scenarios (2)**:
  - S4.3.1 — "The Web App Can't Reach the Database"
  - S4.3.2 — "Container A Can Talk to B but Not to C — Why?"
- **Tests**: Type 3, Type 5

#### M4.4 — Resource Exhaustion

- **Objective**: Diagnose and fix OOM kills and CPU starvation.
- **Prerequisites**: M4.3.
- **Concepts introduced**: OOM killer logs, `docker stats`, cgroup memory limits, CPU throttling.
- **Scenarios (2)**:
  - S4.4.1 — "Containers Are Dying Randomly — Find the OOM Killer"
  - S4.4.2 — "One Service Is Starving the Others of CPU"
- **Tests**: Type 5, Type 3

#### M4.5 — Volume Corruption and Data Recovery

- **Objective**: Recover data from a corrupted or orphaned volume.
- **Prerequisites**: M4.4.
- **Concepts introduced**: Orphaned volumes, `docker volume ls`, mounting a volume into a recovery
  container, volume backup/restore patterns.
- **Scenarios (2)**:
  - S4.5.1 — "The Container Is Gone but the Volume Still Has Data — Rescue It"
  - S4.5.2 — "Back Up a Volume Before Destroying It"
- **Tests**: Type 5, Type 4

#### M4.6 — Misconfigured Compose Files

- **Objective**: Find and fix common docker-compose mistakes.
- **Prerequisites**: M4.5.
- **Concepts introduced**: YAML indentation, env var interpolation, version mismatches, depends_on
  vs healthcheck, restart policies in compose.
- **Scenarios (1)**:
  - S4.6.1 — "The Compose File Looks Right but the Stack Won't Come Up"
- **Tests**: Type 3, Type 5

#### M4.7 — Image Vulnerabilities and Scanning

- **Objective**: Scan images, interpret results, and remediate.
- **Prerequisites**: M4.6.
- **Concepts introduced**: `docker scout`, `trivy`, CVEs, base image selection, distroless as a
  remediation.
- **Scenarios (1)**:
  - S4.7.1 — "Scan Your Image, Find 200 CVEs, Fix the Top 5"
- **Tests**: Type 4

**Level 4 Capstone**: S4.7.1.

---

### Level 5 — Professional

#### M5.1 — Health Checks and Restart Policies

- **Objective**: Make containers self-heal.
- **Prerequisites**: Level 4.
- **Concepts introduced**: HEALTHCHECK directive, `--health-cmd`, restart policies (no, always,
  unless-stopped, on-failure), `--restart-condition`.
- **Scenarios (2)**:
  - S5.1.1 — "The Process Is Running but the App Is Hung — Add a Health Check"
  - S5.1.2 — "Choose the Right Restart Policy for a Web Server vs a Worker"
- **Tests**: Type 2, Type 4

#### M5.2 — Observability

- **Objective**: Aggregate logs, expose metrics, trace requests.
- **Prerequisites**: M5.1.
- **Concepts introduced**: Log aggregation patterns, Prometheus metrics from containers,
  OpenTelemetry traces, structured logging (JSON).
- **Scenarios (2)**:
  - S5.2.1 — "Centralize Logs From All Containers in a Stack"
  - S5.2.2 — "Expose a /metrics Endpoint and Scrape It"
- **Tests**: Type 2, Type 4

#### M5.3 — Production Image Hardening

- **Objective**: Build images that are small, non-root, and have minimal attack surface.
- **Prerequisites**: M5.2.
- **Concepts introduced**: Distroless base images, `FROM scratch`, `USER` directive, no shell,
  `--read-only`, minimal package install.
- **Scenarios (2)**:
  - S5.3.1 — "Convert a Fat Python Image Into a Distroless One"
  - S5.3.2 — "Run the Container Read-Only"
- **Tests**: Type 4

#### M5.4 — Secret Management

- **Objective**: Handle secrets without baking them into images.
- **Prerequisites**: M5.3.
- **Concepts introduced**: Docker secrets (swarm), secrets in compose v2, `--secret` flag, env var
  risks, secret rotation.
- **Scenarios (1)**:
  - S5.4.1 — "Stop Putting Passwords in the Dockerfile"
- **Tests**: Type 4

#### M5.5 — Zero-Downtime Deployments

- **Objective**: Update a running service without dropping requests.
- **Prerequisites**: M5.4.
- **Concepts introduced**: Blue-green deployment with two containers, rolling update with compose,
  draining connections, health gates.
- **Scenarios (2)**:
  - S5.5.1 — "Deploy a New Version Without Dropping a Single Request"
  - S5.5.2 — "Rolling Update with Health Gate"
- **Tests**: Type 4

#### M5.6 — Rollback Strategies

- **Objective**: Roll back a bad deployment quickly and safely.
- **Prerequisites**: M5.5.
- **Concepts introduced**: Image tags as rollback points, `docker-compose up --no-deps` with old
  tag, rollback drills.
- **Scenarios (1)**:
  - S5.6.1 — "The New Version Is Broken — Roll Back in Under 60 Seconds"
- **Tests**: Type 5

#### M5.7 — CI/CD with Docker

- **Objective**: Build, scan, sign, and push images in a CI pipeline.
- **Prerequisites**: M5.6.
- **Concepts introduced**: GitHub Actions building Docker images, multi-arch builds
  (`docker buildx`), image signing (cosign), SBOM.
- **Scenarios (2)**:
  - S5.7.1 — "Build and Push on Every Commit to dev"
  - S5.7.2 — "Sign Your Image with Cosign"
- **Tests**: Type 4

#### M5.8 — Cost and Resource Optimization

- **Objective**: Right-size containers and reduce image storage costs.
- **Prerequisites**: M5.7.
- **Concepts introduced**: Right-sizing based on `docker stats`, multi-arch overhead, registry
  cleanup policies, build cache reuse across pipelines.
- **Scenarios (1)**:
  - S5.8.1 — "Your Docker Bill Is Too High — Find the Waste"
- **Tests**: Type 4

**Level 5 Capstone**: S5.8.1.

---

### Level 6 — Expert

These scenarios intentionally give the learner incomplete information. There is no step-by-step. The
learner must investigate.

#### M6.1 — Mysterious Container Crashes

- **Objective**: Diagnose crashes with minimal information.
- **Prerequisites**: Level 5.
- **Concepts introduced**: Crash signature analysis, exit code interpretation, system logs, dmesg.
- **Scenarios (2)**:
  - S6.1.1 — "The Service Has Crashed Three Times in the Last Hour. Nobody Knows Why."
  - S6.1.2 — "Exit Code 137 — What Does That Even Mean?"
- **Tests**: Type 5 (Incident)

#### M6.2 — Network Performance Degradation

- **Objective**: Diagnose slow container networking.
- **Prerequisites**: M6.1.
- **Concepts introduced**: `docker network inspect`, MTU mismatches, bridge vs host vs overlay,
  conntrack exhaustion.
- **Scenarios (1)**:
  - S6.2.1 — "Container-to-Container Latency Doubled Overnight. Diagnose It."
- **Tests**: Type 5

#### M6.3 — Memory Leak Investigation

- **Objective**: Find a memory leak in a containerized app.
- **Prerequisites**: M6.2.
- **Concepts introduced**: Long-running stats sampling, RSS growth patterns, identifying leaky
  process, restart as mitigation vs fix.
- **Scenarios (1)**:
  - S6.3.1 — "Memory Usage Climbs Steadily Over 6 Hours. The App Doesn't Crash but the Host OOMs
    Eventually."
- **Tests**: Type 5

#### M6.4 — Intermittent Failures

- **Objective**: Diagnose flaky, non-reproducible failures.
- **Prerequisites**: M6.3.
- **Concepts introduced**: Race conditions, startup order, retry storms, idempotency.
- **Scenarios (2)**:
  - S6.4.1 — "One in Ten Requests Fails. Reproduce It Locally."
  - S6.4.2 — "The Compose Stack Comes Up Fine 80% of the Time. Find the Race."
- **Tests**: Type 5

#### M6.5 — Cascading Service Failures

- **Objective**: Diagnose a cascade where one failure took down multiple services.
- **Prerequisites**: M6.4.
- **Concepts introduced**: Failure isolation, bulkheads, timeouts vs retries, circuit breakers.
- **Scenarios (1)**:
  - S6.5.1 — "The Database Was Slow, Then Everything Died. Reconstruct the Cascade."
- **Tests**: Type 5

#### M6.6 — Storage I/O Bottlenecks

- **Objective**: Diagnose slow container storage.
- **Prerequisites**: M6.5.
- **Concepts introduced**: `docker stats` IO columns, overlay2 performance, volume driver
  performance, bind mount vs volume performance characteristics.
- **Scenarios (1)**:
  - S6.6.1 — "The Database Container Is Slow. Is It Docker's Fault?"
- **Tests**: Type 5

**Level 6 Capstone**: S6.6.1.

---

### Level 7 — Master

#### M7.1 — Master Capstone

- **Objective**: Take a vague business requirement, design, implement, test, break, recover, and
  explain.
- **Prerequisites**: All prior levels.
- **The brief (open-ended)**: "We need to deploy a small web application. It should be reliable,
  secure, observable, and easy for developers to update."
- The learner must design the architecture themselves. No step-by-step solution is provided.
- **Scenarios (1)**:
  - S7.1.1 — "Build It"
- See Section 10 for the full capstone structure and rubric.

---

## 6. Scenario Progression

Each scenario within a module follows the same learning loop:

```
CONTEXT -> PROBLEM -> THINK -> TRY -> OBSERVE -> INVESTIGATE -> HINT -> SOLVE -> VALIDATE -> UNDERSTAND -> BREAK -> RECOVER -> IMPROVE -> REFLECT
```

Not every scenario uses every step. But the philosophy holds throughout.

### Scenario naming pattern

- Filesystem: `level-{N}-{level-slug}/{NN}-{module-slug}/S{N.M.S}-{scenario-slug}/`
- Example: `level-3-intermediate/01-debugging-running-containers/S3.1.1-app-unresponsive/`

### Distribution across test types (target mix per level)

| Level | Knowledge | Guided | Troubleshooting | Challenge | Incident | Production | Capstone |
| ----- | --------- | ------ | --------------- | --------- | -------- | ---------- | -------- |
| 0     | 30%       | 60%    | 10%             | 0%        | 0%       | 0%         | 0%       |
| 1     | 20%       | 50%    | 30%             | 0%        | 0%       | 0%         | 0%       |
| 2     | 10%       | 40%    | 40%             | 10%       | 0%       | 0%         | 0%       |
| 3     | 5%        | 25%    | 35%             | 25%       | 10%      | 0%         | 0%       |
| 4     | 0%        | 10%    | 30%             | 20%       | 35%      | 5%         | 0%       |
| 5     | 0%        | 10%    | 20%             | 25%       | 15%      | 30%        | 0%       |
| 6     | 0%        | 0%     | 10%             | 10%       | 80%      | 0%         | 0%       |
| 7     | 0%        | 0%     | 0%              | 0%        | 0%       | 0%         | 100%     |

The progression is clear: hand-holding dominates Level 0, troubleshooting dominates Level 3-4,
incidents dominate Level 6, open-ended capstone dominates Level 7.

---

## 7. Testing Strategy

Seven test types, defined in the original spec. How they appear:

**TYPE 1 — Knowledge Check**: Short conceptual questions. Validates the learner understands _why_,
not just _how_. Used heavily in early levels. Implemented as markdown with a `verify.sh` that checks
the learner's text answer against a set of acceptable keywords OR as a self-graded reflection.

**TYPE 2 — Guided Task**: Learner follows a small task with progressive hints. Validation is
automated via `verify.sh` checking the final state of the system (file exists, container is running,
port is reachable).

**TYPE 3 — Troubleshooting Task**: Something is broken; learner investigates. `setup.sh`
deliberately introduces a problem; `verify.sh` confirms the system is in a working state after the
learner fixes it.

**TYPE 4 — Challenge**: Objective given, no solution. `verify.sh` checks the end state; the path is
up to the learner.

**TYPE 5 — Incident**: Incomplete information, realistic symptoms. `setup.sh` creates a complex
broken state; `verify.sh` checks specific recovery conditions.

**TYPE 6 — Production Scenario**: Real operational problem with trade-offs. Validation may include
qualitative rubric checks (e.g., "image size under 50MB", "container runs as non-root", "no secrets
in env vars").

**TYPE 7 — Capstone**: Combines everything. Open-ended. See Section 10.

### Validation principles

- Never validate "did they run command X". Always validate "is the system in state Y".
- `verify.sh` returns exit code 0 on success, non-zero on failure, with a clear human-readable
  message.
- Each scenario has a `verify.sh` that the learner can run as many times as they want.
- KillerKoda's built-in `check.sh` mechanism calls `verify.sh` and shows the result.

---

## 8. Failure & Debugging Strategy

Failure is not incidental. It is a deliberate teaching tool.

### Failure introduction pattern

| Level | Failure Style                                              | Example                                                             |
| ----- | ---------------------------------------------------------- | ------------------------------------------------------------------- |
| 0     | None — learner is just getting comfortable                 | (none)                                                              |
| 1     | Single isolated failures with obvious cause                | "Container stopped because it had no command"                       |
| 2     | Failures that require combining two concepts               | "App can't reach DB because they're on different networks"          |
| 3     | Failures requiring inspection and reasoning                | "Container is running but app is unresponsive — investigate"        |
| 4     | Multi-component failures, broken deployments               | "Compose stack fails to come up — find the three issues"            |
| 5     | Production failures with operational impact                | "Bad deploy rolled out — roll back without dropping requests"       |
| 6     | Incomplete information, no obvious cause                   | "Service crashed three times in the last hour — here are some logs" |
| 7     | Failures the learner must design for and create themselves | "Break your own deployment, then recover it"                        |

### Failure escalation rules

1. Never introduce a failure before the learner has the tools to fix it.
2. Always explain _why_ the failure happened, not just _how_ to fix it.
3. After a failure is fixed, ask the learner to _intentionally reintroduce_ it to confirm they
   understand the cause.
4. Reflection question at the end of each failure scenario: "What would have prevented this in
   production?"

---

## 9. Adaptive Mentoring Strategy

The mentor's behavior changes based on learner progress, both within a scenario and across
scenarios.

### Within a scenario — progressive hints

```
Hint 1: Direction ("Look at the container's logs.")
Hint 2: Stronger clue ("Look for the line that says 'permission denied'.")
Hint 3: Concept ("Docker containers run as root by default. When they write to a bind-mounted file owned by your host user, the UIDs don't match.")
Hint 4: Specific guidance ("Run: docker exec -u root <container> chown <uid> /path")
```

The learner can request hints at any time. The scenario tracks how many hints were requested.

### Across scenarios — guidance reduction

| Level | Command guidance           | Hint verbosity         |
| ----- | -------------------------- | ---------------------- |
| 0     | Exact commands when needed | Very verbose           |
| 1     | Exact commands when needed | Verbose                |
| 2     | Command categories         | Moderate               |
| 3     | Conceptual pointers only   | Brief                  |
| 4     | "You know what to look at" | Minimal                |
| 5     | Objective only             | None — learner asks    |
| 6     | Symptoms only              | None                   |
| 7     | Vague brief                | None — learner designs |

### Adaptive behavior rules

- If a learner requests Hint 4 and still fails the validation, the scenario offers a "concept
  review" mini-step before letting them try again.
- If a learner completes a scenario with zero hints, the next scenario in the module increases
  difficulty (e.g., removes one of the hints, or adds an extra failure).
- If a learner fails the same scenario three times, the scenario offers to break the problem into
  smaller pieces via sub-tasks.

### Tracking progress

- Per scenario: hint count, attempt count, time spent
- Per module: completion percentage, average hints used
- Per level: capstone passed (boolean)
- Overall: current level, current module, "streak" (consecutive scenarios solved with <2 hints)

---

## 10. Master Capstone Structure (Level 7)

### The Brief

> "We need to deploy a small web application. It should be reliable, secure, observable, and easy
> for developers to update."

That is the entire brief. The learner gets no further instructions.

### What the learner receives

- A zip with a sample web application (Python Flask or Node.js — learner's choice)
- A blank directory
- A 60-minute soft time limit (no hard cutoff)
- The rubric below

### What the learner must produce

1. **Architecture document** (1-2 pages markdown) — what they're building, why each component
   exists, what trade-offs they're accepting.

2. **Working Dockerfile** for the application.

3. **Working docker-compose.yml** that includes the app plus any supporting services (database,
   cache, reverse proxy — learner decides what's needed).

4. **Operational evidence**:
   - Health check endpoint
   - Logs flowing to a central location
   - Metrics endpoint exposed
   - Restart policy in place

5. **Security evidence**:
   - Container runs as non-root
   - No secrets in image
   - Image scanned, top 5 CVEs addressed

6. **Deployment evidence**:
   - One command brings the stack up
   - Zero-downtime update is possible (learner demonstrates)
   - Rollback works (learner demonstrates)

7. **Failure recovery evidence**:
   - Learner intentionally kills the database container; system recovers
   - Learner intentionally corrupts a volume; learner restores from backup
   - Learner pushes a bad image; learner rolls back

8. **Reflection document** (1 page markdown) — what they would do differently, what they would
   harden further, what they would not deploy to production as-is.

### Evaluation Rubric (100 points)

| Category             | Points | Criteria                                                       |
| -------------------- | ------ | -------------------------------------------------------------- |
| Architecture clarity | 15     | Decisions are explained and justified. Trade-offs are named.   |
| Image quality        | 15     | Small, non-root, multi-stage if applicable, scanned.           |
| Compose correctness  | 10     | Stack comes up with one command. depends_on is correct.        |
| Reliability          | 15     | Health checks, restart policies, recovery from container kill. |
| Observability        | 10     | Logs aggregated, metrics exposed, traces if applicable.        |
| Security             | 15     | Non-root, no secrets in image, minimal capabilities.           |
| Deployment flow      | 10     | Zero-downtime update demonstrated. Rollback demonstrated.      |
| Failure recovery     | 5      | Volume restore demonstrated.                                   |
| Reflection           | 5      | Honest about what's missing and what's strong.                 |

Passing score: 75/100. Learner self-evaluates; mentor (in a real mentoring context) reviews.

### What is NOT provided

- No step-by-step solution
- No reference architecture diagram
- No specific technology choices dictated (learner picks the database, the proxy, the registry)
- No command list

---

## 11. Repository Layout

```
Docker-coda/
├── README.md
├── structure.json                        <- ROOT: lists all 8 levels (KillerKoda entry point)
├── CURRICULUM_ARCHITECTURE.md            <- this file
├── SCENARIO_ROADMAP.md                  <- flat list of all 74 scenarios
├── REPO_AUDIT.md                        <- audit of legacy scenarios (Phase 1.5)
├── MENTOR_GUIDE.md                      <- (Phase 10) how a mentor uses this curriculum
├── CONTRIBUTING.md                      <- (Phase 10) how to add new scenarios
├── legacy/                              <- archived original scenarios (reference only)
│   └── README.md                        <- why archived, what's reusable
├── level-0-absolute-beginner/
│   ├── structure.json                   <- LEVEL: lists all scenarios directly (two-tier, not three)
│   ├── README.md                       <- level overview
│   ├── M0.1-works-on-my-machine/        <- module grouping on disk only (no structure.json here)
│   │   └── S0.1.1-it-works-on-my-laptop/
│   │       ├── index.json
│   │       ├── intro.md
│   │       ├── step1/
│   │       │   ├── text.md
│   │       │   └── verify.sh
│   │       ├── step2/
│   │       │   ├── text.md
│   │       │   └── verify.sh
│   │       ├── finish.md
│   │       ├── setup.sh
│   │       └── assets/
│   ├── M0.2-first-container/
│   ├── M0.3-observe-running/
│   └── M0.4-cleanup/
├── level-1-foundations/
│   └── structure.json                   <- LEVEL: empty items until Phase 3 builds scenarios
├── level-2-comfortable/
│   └── structure.json
├── level-3-intermediate/
│   └── structure.json
├── level-4-advanced/
│   └── structure.json
├── level-5-professional/
│   └── structure.json
├── level-6-expert/
│   └── structure.json
└── level-7-master/
    └── structure.json
```

Each scenario folder follows the KillerKoda scenario contract (next section).

---

## 12. Per-Scenario File Contract

Every scenario folder contains exactly these files. This layout matches the standard KillerKoda
scenario format so scenarios can be loaded directly into KillerKoda without modification.

| File / Dir                                | Purpose                                                                                                                                                |
| ----------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `index.json`                              | **Required.** KillerKoda scenario metadata: title, description, intro/steps/finish paths, and `backend.imageid` (the base image the scenario runs in). |
| `intro.md`                                | Shown when learner opens the scenario. Sets context. Short (under 200 words).                                                                          |
| `step1/text.md`, `step2/text.md`, ...     | One task per step directory. Each step is one focused task. Maximum 5 steps per scenario.                                                              |
| `step1/verify.sh`, `step2/verify.sh`, ... | Per-step validation. Called automatically by KillerKoda when learner advances. Exits 0 on success, non-zero with a hint message on failure.            |
| `finish.md`                               | Shown after final step's verify.sh passes. Explanation, reflection, extension.                                                                         |
| `setup.sh`                                | Provisions the environment before the learner starts. Creates files, pulls images, deliberately breaks things in troubleshooting scenarios.            |
| `assets/`                                 | Optional. Static files the scenario needs (sample apps, configs).                                                                                      |

### `index.json` schema (REQUIRED — KillerKoda will reject scenarios without it)

A minimal working `index.json`:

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
        "title": "Step 1 title (shown in the step navigation)",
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

#### Required fields

| Field                      | Purpose                                                                                                                                    |
| -------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------ |
| `title`                    | Shown in the curriculum tree and at the top of the scenario                                                                                |
| `description`              | Short summary shown in the curriculum tree                                                                                                 |
| `details.intro.text`       | Path to `intro.md` (relative to scenario dir)                                                                                              |
| `details.intro.background` | Path to `setup.sh` (relative to scenario dir). KillerKoda runs this before the learner starts.                                             |
| `details.steps[]`          | Array of step objects. Each step MUST have `title`, `text`, `verify`.                                                                      |
| `details.steps[].title`    | Step title shown in the step navigation bar                                                                                                |
| `details.steps[].text`     | Path to `stepN/text.md` (relative to scenario dir)                                                                                         |
| `details.steps[].verify`   | Path to `stepN/verify.sh` (relative to scenario dir). KillerKoda runs this when learner clicks "Check".                                    |
| `details.finish.text`      | Path to `finish.md` (relative to scenario dir)                                                                                             |
| `backend.imageid`          | The base image KillerKoda provisions the learner's environment in. Use `"ubuntu"` for scenarios that need Docker available to the learner. |

#### Common mistakes (we made these — don't repeat)

1. **Forgetting `backend.imageid`** → KillerKoda error: `imageId unknown`. Every scenario must
   specify which image to run the learner's terminal in. For Docker scenarios, `"ubuntu"` is correct
   (the Ubuntu image comes with the toolchain needed to install Docker inside the learner
   environment).

2. **Putting only `title`/`description`/`difficulty`/`time`/`tags` at top level** → KillerKoda
   ignores all of these. They're not part of the schema. The schema requires `title`, `description`,
   `details`, and `backend`. Difficulty/time/tags can be added as extra fields if you want, but
   they're not used by KillerKoda.

3. **Forgetting `details.intro.background`** → KillerKoda runs `setup.sh` from this field. Without
   it, the environment is never provisioned and the first step's verify will fail.

4. **Forgetting `details.steps[].verify`** → the step will have no "Check" button; learner can't
   progress.

5. **Forgetting `details.finish.text`** → learner finishes the last step but never sees the
   post-completion explanation.

### How files get to the learner (CRITICAL — read this before writing setup.sh)

Killercoda does NOT mount the scenario repo into the learner environment. The scenario directory you
see in GitHub does not exist on the learner's machine. The learner's working directory is `/root/`
(since `backend.imageid` is `ubuntu`).

This has major implications for `setup.sh` and step `text.md`:

#### What CAN reach the learner

| Mechanism                                         | How                                                                                                            | Where it lands                 | Reliability                                                                                 |
| ------------------------------------------------- | -------------------------------------------------------------------------------------------------------------- | ------------------------------ | ------------------------------------------------------------------------------------------- |
| **`{{exec}}` heredoc in step text** (RECOMMENDED) | Put a `cat > filename <<'EOF' ... EOF` block in step text with `{{exec}}` after the closing ` ``` `            | `/root/<filename>`             | Most reliable — file content is in the markdown, learner clicks to create it                |
| **`{{exec}}` for any clickable command**          | Add `{{exec}}` after the closing ` ``` ` of any bash code block in step text                                   | n/a — runs in learner terminal | Most reliable — turns code blocks into click-to-run buttons                                 |
| **`setup.sh` writes files with absolute paths**   | `cat > /root/app.py <<'EOF' ... EOF` in setup.sh                                                               | wherever you write it          | Reliable — setup.sh runs in `/root/` so absolute paths work                                 |
| **`assets` block in `index.json`**                | Put files in `assets/`, declare `{"file": "app.py", "target": "~/"}` in `index.json`'s `details.assets.host01` | supposed to land in `/root/`   | **DID NOT WORK IN PRACTICE** — files were not provisioned to `/root/`. Do not rely on this. |

#### The `{{exec}}` pattern (RECOMMENDED — use this)

Every `bash` code block in a step's `text.md` can be made clickable by adding `{{exec}}` immediately
after the closing ` ``` `:

```markdown
Create the file:

\`\`\`bash cat > app.py <<'PYEOF' def handle_request(route): match route.split("/"): case [""]:
return "Welcome to the home page." PYEOF \`\`\`{{exec}}

Now run it:

\`\`\`bash python3 app.py \`\`\`{{exec}}
```

When rendered by Killercoda, each `{{exec}}` block becomes a button. The learner clicks → the entire
code block runs in their terminal. No copy-paste needed.

This is the **most reliable** pattern because the file content is embedded directly in the step text
— no provisioning mechanism needed.

#### What CANNOT reach the learner

- ❌ The scenario repo directory (the one containing `intro.md`, `setup.sh`, etc.) — it is NOT
  mounted
- ❌ `$(dirname "$0")` in `setup.sh` — points to wherever Killercoda staged the script, not the
  scenario repo
- ❌ `assets/app.py` as a path in step text — there is no `assets/` directory in the learner's
  `/root/`
- ❌ `filesystem/` directory — this exists in the learner's `/root/` but we have NOT confirmed
  what's in it; do not rely on writing to it
- ❌ The `assets` block in `index.json` — we tried this and the files were NOT copied to `/root/`;
  do not use this pattern until we understand why

#### What `setup.sh` should do (and NOT do)

`setup.sh` (the `background` script) runs in the learner's environment, in `/root/`, BEFORE the
learner sees step 1. It can:

- Pull Docker images (`docker pull nginx:alpine`)
- Create containers the learner will inspect (`docker run -d --name observer-nginx nginx:alpine`)
- Clean up prior state (`docker rm -f leftover-container`)
- Write files to absolute paths (`cat > /root/some-config.yaml`)

It should NOT:

- Reference `$(dirname "$0")` or `$SCENARIO_DIR` — the scenario repo isn't on the learner's machine
- Write to `assets/` — there's no `assets/` directory in the learner's `/root/`
- Generate static files that the learner will create themselves via `{{exec}}` blocks (duplicate
  work)

If a file is static (doesn't change between runs), embed it as a `{{exec}}` heredoc in step text. If
a file is dynamic (must be generated by setup logic), have `setup.sh` write it to an absolute path
like `/root/<filename>` or `/tmp/<filename>`.

#### Logs and debugging

Background script output (stdout/stderr) goes to `/var/log/killercoda` on the learner's machine. If
a scenario's setup.sh fails silently, check there: `cat /var/log/killercoda`.

### `structure.json` — the curriculum index (two-tier hierarchy)

KillerKoda uses `structure.json` files to discover scenarios and render the curriculum tree. The
curriculum uses a **two-tier** hierarchy:

1. **Root `structure.json`** (at repo root) — lists the 8 levels. Each level is treated as a
   "section" by KillerKoda.
2. **Per-Level `structure.json`** (e.g., `level-0-absolute-beginner/structure.json`) — lists
   scenarios directly. Each item's `path` points to a scenario directory (a directory containing
   `intro.md`, `setup.sh`, etc.).

KillerKoda does NOT support a third tier of nesting. A `structure.json`'s `items` must point to
scenario directories, not to other sections. (We learned this the hard way — initially tried a
three-tier hierarchy: root → level → module → scenario. KillerKoda rejected it with "referenced
directory is not a scenario" because the module directories contained `structure.json` files but no
`intro.md`/`setup.sh`.)

#### Module grouping on disk

Even though the structure.json is two-tier, we still group scenarios into module directories on disk
for organizational clarity. The `path` field in the level's structure.json uses a nested path like
`M0.1-works-on-my-machine/S0.1.1-it-works-on-my-laptop` to point to the scenario directory inside
the module directory.

Module directories do NOT have their own `structure.json` — that would create a third tier, which
KillerKoda rejects. The module grouping exists only on disk and in the scenario titles (e.g.,
"S0.1.1 — It Works on My Laptop" implies "module 0.1, scenario 1").

#### Root `structure.json` format

```json
{
  "title": "Docker — From Absolute Beginner to Master",
  "description": "...",
  "items": [
    { "path": "level-0-absolute-beginner", "title": "Level 0 — Absolute Beginner" },
    { "path": "level-1-foundations",        "title": "Level 1 — Foundations" },
    ...
  ]
}
```

#### Per-Level `structure.json` format

```json
{
  "title": "Level 0 — Absolute Beginner",
  "description": "...",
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

#### Rules for `structure.json`

- Every level directory MUST have a `structure.json` listing its scenarios directly (NOT via module
  subdirectories).
- The `path` field is relative to the structure.json's directory. Nested paths (e.g.,
  `M0.1-.../S0.1.1-...`) are supported.
- Module directories MUST NOT have their own `structure.json` — that would create a third tier,
  which KillerKoda rejects.
- The `title` field is what KillerKoda displays in the curriculum tree.
- The `description` field is what KillerKoda shows when the learner hovers or opens the section.
- Levels 1-7 currently have empty `items` arrays because their scenarios haven't been built yet. As
  each phase completes, the corresponding level's `structure.json` is updated to list its scenarios
  directly.

### Why per-step verify (not a single root-level verify.sh)

The original architecture draft specified a single root-level `verify.sh`. We've revised this to
match the standard KillerKoda layout (per-step verify) for three reasons:

1. **Progressive feedback** — the learner learns whether they got step 1 right before attempting
   step 2, rather than discovering at the end that they were wrong from the start
2. **KillerKoda native** — the platform expects this layout; a root-level `verify.sh` would require
   custom integration
3. **Granular hints** — when step 2's verify fails, the hint can be specific to step 2's concept,
   not a generic "something is wrong"

### `setup.sh` rules

- Must be idempotent (running it twice produces the same state).
- Must check for required tools (`docker`, `docker-compose`) and fail with a clear message if
  missing.
- Must NOT print anything on success (KillerKoda captures stdout).
- Must complete in under 60 seconds for Levels 0-3, under 120 seconds for Levels 4-7.
- Must clean up any prior state from a previous run (containers, volumes, networks created by this
  scenario).

### `verify.sh` rules (per step)

- Must check final state, not command history. Never check whether a particular command was run.
- Must print a clear `PASS: <message>` on success.
- Must print a clear `FAIL: <hint>` on failure (not just an exit code).
- Must exit 0 on success, 1 on failure.
- Must complete in under 10 seconds.
- Must be safe to re-run (idempotent).

### `intro.md` rules

- Maximum 200 words.
- Must contain: Situation, Mission, What You Already Know, What You Need to Figure Out.
- Must NOT contain the answer.
- Must NOT pre-teach concepts — concepts come just-in-time in the steps.

### Step `text.md` rules

- Each step is one task. Not three tasks in one file.
- Step text introduces the concept _because the learner needs it_ to solve the current task — not
  before.
- Step text ends with a clear "Run `verify.sh`" call to action (or moves to the next step).
- Step text must NOT give the full answer. Hints go in a "Hints" section at the bottom of the file.
- Every step must have a Hints section with Hint 1 through Hint 4 (direction → clue → concept →
  specific command).

### `finish.md` rules

- Must contain all four sections: "What Actually Happened", "Why This Matters", "Break It / Think
  About This", "Challenge".
- "Break It" — a way for the learner to intentionally reintroduce the failure and confirm they
  understand the cause.
- "Think About This" — one reflection question that requires the learner to reason about an edge
  case or alternative scenario.
- "Challenge" — a harder extension of the same problem that requires the learner to apply the
  concept independently.

---

## 13. Quality Checklist

Before any scenario is merged into the dev branch, it must pass this 15-point check (from the
original spec):

1. **Can a complete beginner start from zero?** — Yes, Level 0 assumes nothing.
2. **Does every concept appear because it is needed?** — Yes, no theory dumps.
3. **Does difficulty increase naturally?** — Yes, see the dependency map in Section 3.
4. **Are there realistic failures?** — Yes, see Section 8.
5. **Are learners required to think?** — Yes, hints are progressive, not immediate.
6. **Are there enough troubleshooting scenarios?** — Yes, ~35% of all scenarios.
7. **Are there automated validation checks?** — Yes, every scenario has `verify.sh`.
8. **Does guidance decrease over time?** — Yes, see Section 9.
9. **Does the learner eventually work independently?** — Yes, Level 6 gives only symptoms.
10. **Does the final level resemble real professional engineering?** — Yes, Level 7 is open-ended
    with a rubric.
11. **Are explanations simple enough for a beginner?** — Yes, language style guide enforced per
    scenario.
12. **Is the technical content still accurate and deep?** — Yes, each scenario technically reviewed.
13. **Are scenarios connected rather than isolated?** — Yes, dependency map in Section 3.
14. **Does the curriculum avoid command memorization?** — Yes, every command is contextualized.
15. **Does the learner understand WHY, not just HOW?** — Yes, every `finish.md` includes a "Why this
    matters" section.

---

## 14. Phase 2+ Roadmap

This architecture document is Phase 1. Subsequent phases produce the actual scenarios.

| Phase | Scope                                                     | Output                                 |
| ----- | --------------------------------------------------------- | -------------------------------------- |
| 1     | Architecture + curriculum map (this file)                 | `CURRICULUM_ARCHITECTURE.md`           |
| 2     | Level 0 — all 6 scenarios, fully executable               | `level-0-absolute-beginner/` populated |
| 3     | Level 1 — all 10 scenarios                                | `level-1-foundations/` populated       |
| 4     | Level 2 — all 9 scenarios                                 | `level-2-comfortable/` populated       |
| 5     | Level 3 — all 14 scenarios                                | `level-3-intermediate/` populated      |
| 6     | Level 4 — all 12 scenarios                                | `level-4-advanced/` populated          |
| 7     | Level 5 — all 14 scenarios                                | `level-5-professional/` populated      |
| 8     | Level 6 — all 8 scenarios                                 | `level-6-expert/` populated            |
| 9     | Level 7 — capstone                                        | `level-7-master/` populated            |
| 10    | Cross-scenario polish, mentor's guide, contribution guide | `MENTOR_GUIDE.md`, `CONTRIBUTING.md`   |

Each phase commits to the `dev` branch of the `Docker-coda` repo as it completes.

---

## 15. Final Principle

This curriculum exists to produce engineers who can take an unfamiliar problem and approach it
methodically — not engineers who memorized a cheat sheet.

Every scenario, every hint, every validation, every failure was designed with that outcome in mind.

The metric of success is not "the learner completed all 74 scenarios." The metric of success is "the
learner can take an unfamiliar broken containerized system and know what to do."
