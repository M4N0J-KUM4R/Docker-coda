# Scenario Roadmap

This roadmap is generated from the scenarios registered in the level `structure.json` files. It
distinguishes the **74-scenario curriculum target** from the **67 scenarios currently present and
registered**.

For the curriculum design, dependency graph, testing strategy, and scenario contract, see
[`CURRICULUM_ARCHITECTURE.md`](./CURRICULUM_ARCHITECTURE.md).

## Level 0 — Absolute Beginner (6 registered)

| ID       | Module              | Scenario                                                                                                                             |
| -------- | ------------------- | ------------------------------------------------------------------------------------------------------------------------------------ |
| `S0.1.1` | Works On My Machine | [It Works on My Laptop, Not on the Server](./level-0-absolute-beginner/M0.1-works-on-my-machine/S0.1.1-it-works-on-my-laptop/)       |
| `S0.2.1` | First Container     | [Run Hello World](./level-0-absolute-beginner/M0.2-first-container/S0.2.1-run-hello-world/)                                          |
| `S0.2.2` | First Container     | [Run a Container in the Background](./level-0-absolute-beginner/M0.2-first-container/S0.2.2-run-in-background/)                      |
| `S0.3.1` | Observe Running     | [What's Running on This Machine?](./level-0-absolute-beginner/M0.3-observe-running/S0.3.1-whats-running/)                            |
| `S0.3.2` | Observe Running     | [What Did That Container Just Do? (logs)](./level-0-absolute-beginner/M0.3-observe-running/S0.3.2-what-did-it-do-logs/)              |
| `S0.4.1` | Cleanup             | [The Machine is Full of Junk, Clean It Up (Level 0 Capstone)](./level-0-absolute-beginner/M0.4-cleanup/S0.4.1-machine-full-of-junk/) |

## Level 1 — Foundations (10 registered)

| ID       | Module                | Scenario                                                                                                                                   |
| -------- | --------------------- | ------------------------------------------------------------------------------------------------------------------------------------------ |
| `S1.1.1` | Images Vs Containers  | [Where Did That File Come From?](./level-1-foundations/M1.1-images-vs-containers/S1.1.1-where-did-that-file-come-from/)                    |
| `S1.1.2` | Images Vs Containers  | [I Changed a File in the Container — Is It Saved?](./level-1-foundations/M1.1-images-vs-containers/S1.1.2-changed-file-not-saved/)         |
| `S1.2.1` | Tags Registries       | [Why Did `docker pull nginx` Pull a Different Image Than Last Month?](./level-1-foundations/M1.2-tags-registries/S1.2.1-latest-tag-drift/) |
| `S1.2.2` | Tags Registries       | [Pin the Image by Digest, Not by Tag](./level-1-foundations/M1.2-tags-registries/S1.2.2-pin-image-by-digest/)                              |
| `S1.3.1` | Run Options           | [Give Your Container a Name You Can Remember](./level-1-foundations/M1.3-run-options/S1.3.1-name-your-containers/)                         |
| `S1.3.2` | Run Options           | [Pass Configuration Without Rebuilding the Image](./level-1-foundations/M1.3-run-options/S1.3.2-pass-config-at-runtime/)                   |
| `S1.4.1` | Talk To Running       | [The App Is Acting Weird, Get Inside and Look](./level-1-foundations/M1.4-talk-to-running/S1.4.1-inside-a-running-container/)              |
| `S1.5.1` | Volumes Intro         | [I Restarted the Container and My Data Is Gone](./level-1-foundations/M1.5-volumes-intro/S1.5.1-data-gone-after-restart/)                  |
| `S1.5.2` | Volumes Intro         | [Use a Volume So Data Survives](./level-1-foundations/M1.5-volumes-intro/S1.5.2-first-volume/)                                             |
| `S1.6.1` | Port Mapping Capstone | [I Can Reach It From Inside but Not From My Browser](./level-1-foundations/M1.6-port-mapping-capstone/S1.6.1-open-the-port/)               |

## Level 2 — Comfortable User (8 registered)

| ID       | Module               | Scenario                                                                                                               |
| -------- | -------------------- | ---------------------------------------------------------------------------------------------------------------------- |
| `S2.1.1` | Build Image          | [Package a Python App Into an Image](./level-2-comfortable/M2.1-build-image/S2.1.1-package-python-app/)                |
| `S2.1.2` | Build Image          | [CMD vs ENTRYPOINT: Which One When?](./level-2-comfortable/M2.1-build-image/S2.1.2-cmd-vs-entrypoint/)                 |
| `S2.2.1` | Layers Cache         | [Why Is Every Rebuild So Slow?](./level-2-comfortable/M2.2-layers-cache/S2.2.1-cache-rebuild-fast/)                    |
| `S2.2.2` | Layers Cache         | [Why Is My Image So Big?](./level-2-comfortable/M2.2-layers-cache/S2.2.2-image-size-matters/)                          |
| `S2.3.1` | Env Config           | [One Image, Every Environment](./level-2-comfortable/M2.3-env-config/S2.3.1-one-image-many-envs/)                      |
| `S2.4.1` | Compose Multi        | [Two Containers, One File](./level-2-comfortable/M2.4-compose-multi/S2.4.1-two-containers-compose/)                    |
| `S2.5.1` | Container Networking | [The App Reaches the Database by Name](./level-2-comfortable/M2.5-container-networking/S2.5.1-app-reaches-db-by-name/) |
| `S2.5.2` | Container Networking | [Capstone: Full Stack in Compose](./level-2-comfortable/M2.5-container-networking/S2.5.2-compose-capstone/)            |

## Level 3 — Intermediate Engineer (9 registered)

| ID       | Module          | Scenario                                                                                                            |
| -------- | --------------- | ------------------------------------------------------------------------------------------------------------------- |
| `S3.1.1` | Debug Running   | [Running but Unresponsive](./level-3-intermediate/M3.1-debug-running/S3.1.1-app-unresponsive/)                      |
| `S3.1.2` | Debug Running   | [What Did the Container Change?](./level-3-intermediate/M3.1-debug-running/S3.1.2-what-files-did-container-change/) |
| `S3.2.1` | Logging         | [Logs Are a Stream, Not a File](./level-3-intermediate/M3.2-logging/S3.2.1-logs-are-a-stream/)                      |
| `S3.3.1` | Resource Limits | [The Runaway Container](./level-3-intermediate/M3.3-resource-limits/S3.3.1-runaway-container/)                      |
| `S3.4.1` | Security Basics | [Stop Running as Root](./level-3-intermediate/M3.4-security-basics/S3.4.1-stop-running-as-root/)                    |
| `S3.5.1` | Networks Deep   | [Design Your Own Network Topology](./level-3-intermediate/M3.5-networks-deep/S3.5.1-custom-bridge-design/)          |
| `S3.6.1` | Bind Vs Named   | [Choosing the Right Mount](./level-3-intermediate/M3.6-bind-vs-named/S3.6.1-choosing-the-right-mount/)              |
| `S3.7.1` | Multi Stage     | [Multi-Stage: Small Final Image](./level-3-intermediate/M3.7-multi-stage/S3.7.1-small-final-image/)                 |
| `S3.8.1` | Registries      | [Run Your Own Private Registry](./level-3-intermediate/M3.8-registries/S3.8.1-private-registry/)                    |

## Level 4 — Advanced Engineer (12 registered)

| ID       | Module              | Scenario                                                                                                                   |
| -------- | ------------------- | -------------------------------------------------------------------------------------------------------------------------- |
| `S4.1.1` | Broken Deployments  | [The Deployment Worked Yesterday and Fails Today](./level-4-advanced/M4.1-broken-deployments/S4.1.1-latest-drift-deploy/)  |
| `S4.1.2` | Broken Deployments  | [The Container Starts and Immediately Exits](./level-4-advanced/M4.1-broken-deployments/S4.1.2-container-exits-instantly/) |
| `S4.2.1` | Permissions         | [Permission Denied on the Data Directory](./level-4-advanced/M4.2-permissions/S4.2.1-cannot-write-data-dir/)               |
| `S4.2.2` | Permissions         | [Bind-Mount Permission Hell](./level-4-advanced/M4.2-permissions/S4.2.2-bind-mount-permissions-hell/)                      |
| `S4.3.1` | Network Failures    | [The Web App Can't Reach the Database](./level-4-advanced/M4.3-network-failures/S4.3.1-cannot-reach-database/)             |
| `S4.3.2` | Network Failures    | [Container A Can Talk to B but Not to C — Why?](./level-4-advanced/M4.3-network-failures/S4.3.2-talks-to-b-not-c/)         |
| `S4.4.1` | Resource Exhaustion | [Find the OOM Killer's Victim](./level-4-advanced/M4.4-resource-exhaustion/S4.4.1-find-the-oom-killer/)                    |
| `S4.4.2` | Resource Exhaustion | [CPU Starvation: Everything Is Slow](./level-4-advanced/M4.4-resource-exhaustion/S4.4.2-cpu-starvation/)                   |
| `S4.5.1` | Volume Corruption   | [Rescue Data From a Damaged Volume](./level-4-advanced/M4.5-volume-corruption/S4.5.1-rescue-volume-data/)                  |
| `S4.5.2` | Volume Corruption   | [Backup Before Destroy](./level-4-advanced/M4.5-volume-corruption/S4.5.2-backup-before-destroy/)                           |
| `S4.6.1` | Compose Misconfig   | [The Stack Won't Come Up](./level-4-advanced/M4.6-compose-misconfig/S4.6.1-stack-wont-come-up/)                            |
| `S4.7.1` | Vulnerabilities     | [Scan and Fix CVEs](./level-4-advanced/M4.7-vulnerabilities/S4.7.1-scan-and-fix-cves/)                                     |

## Level 5 — Professional (13 registered)

| ID       | Module            | Scenario                                                                                                                                    |
| -------- | ----------------- | ------------------------------------------------------------------------------------------------------------------------------------------- |
| `S5.1.1` | Health Restart    | [The Process Is Running but the App Is Hung — Add a Health Check](./level-5-professional/M5.1-health-restart/S5.1.1-hung-app-health-check/) |
| `S5.1.2` | Health Restart    | [Choose the Right Restart Policy for a Web Server vs a Worker](./level-5-professional/M5.1-health-restart/S5.1.2-restart-policy-choices/)   |
| `S5.2.1` | Observability     | [Centralize Logs From All Containers in a Stack](./level-5-professional/M5.2-observability/S5.2.1-centralize-logs/)                         |
| `S5.2.2` | Observability     | [Expose a /metrics Endpoint and Scrape It](./level-5-professional/M5.2-observability/S5.2.2-metrics-endpoint/)                              |
| `S5.3.1` | Hardening         | [Convert a Fat Python Image Into a Distroless One](./level-5-professional/M5.3-hardening/S5.3.1-fat-to-minimal-image/)                      |
| `S5.3.2` | Hardening         | [Run the Container Read-Only](./level-5-professional/M5.3-hardening/S5.3.2-readonly-container/)                                             |
| `S5.4.1` | Secrets           | [Stop Putting Passwords in the Dockerfile](./level-5-professional/M5.4-secrets/S5.4.1-no-passwords-in-dockerfile/)                          |
| `S5.5.1` | Zero Downtime     | [Deploy a New Version Without Dropping a Single Request](./level-5-professional/M5.5-zero-downtime/S5.5.1-zero-downtime-deploy/)            |
| `S5.5.2` | Zero Downtime     | [Rolling Update with Health Gate](./level-5-professional/M5.5-zero-downtime/S5.5.2-rolling-update-health-gate/)                             |
| `S5.6.1` | Rollback          | [The New Version Is Broken — Roll Back in Under 60 Seconds](./level-5-professional/M5.6-rollback/S5.6.1-rollback-under-60-seconds/)         |
| `S5.7.1` | Cicd              | [Build and Push on Every Commit to dev](./level-5-professional/M5.7-cicd/S5.7.1-build-push-on-commit/)                                      |
| `S5.7.2` | Cicd              | [Pin Your Image by Digest](./level-5-professional/M5.7-cicd/S5.7.2-pin-the-digest/)                                                         |
| `S5.8.1` | Cost Optimization | [Your Docker Bill Is Too High — Find the Waste](./level-5-professional/M5.8-cost-optimization/S5.8.1-find-the-waste/)                       |

## Level 6 — Expert (8 registered)

| ID       | Module       | Scenario                                                                                                                                     |
| -------- | ------------ | -------------------------------------------------------------------------------------------------------------------------------------------- |
| `S6.1.1` | Crashes      | [The Service Has Crashed Three Times in the Last Hour. Nobody Knows Why.](./level-6-expert/M6.1-crashes/S6.1.1-crash-loop-mystery/)          |
| `S6.1.2` | Crashes      | [Exit Code 137 — What Does That Even Mean?](./level-6-expert/M6.1-crashes/S6.1.2-exit-code-137/)                                             |
| `S6.2.1` | Net Perf     | [Container-to-Container Latency Doubled Overnight. Diagnose It.](./level-6-expert/M6.2-net-perf/S6.2.1-container-latency-doubled/)           |
| `S6.3.1` | Memory Leak  | [Memory Usage Climbs Steadily Over 6 Hours. The Host OOMs Eventually.](./level-6-expert/M6.3-memory-leak/S6.3.1-memory-climbs-oom/)          |
| `S6.4.1` | Intermittent | [One in Ten Requests Fails. Reproduce It Locally.](./level-6-expert/M6.4-intermittent/S6.4.1-one-in-ten-fails/)                              |
| `S6.4.2` | Intermittent | [The Compose Stack Comes Up Fine 80% of the Time. Find the Race.](./level-6-expert/M6.4-intermittent/S6.4.2-compose-race/)                   |
| `S6.5.1` | Cascades     | [The Database Was Slow, Then Everything Died. Reconstruct the Cascade.](./level-6-expert/M6.5-cascades/S6.5.1-db-slow-then-everything-died/) |
| `S6.6.1` | Storage Io   | [The Database Container Is Slow. Is It Docker's Fault?](./level-6-expert/M6.6-storage-io/S6.6.1-db-slow-is-it-docker/)                       |

## Level 7 — Master (1 registered)

| ID       | Module   | Scenario                                                    |
| -------- | -------- | ----------------------------------------------------------- |
| `S7.1.1` | Capstone | [Build It](./level-7-master/M7.1-capstone/S7.1.1-build-it/) |

## Curriculum target and gaps

- **Planned target:** 74 scenarios across 45 modules and 8 levels.
- **Currently registered:** 67 scenarios across 45 module directories and 8 levels.
- **Not present in the repository:** `S2.4.2`, `S3.2.2`, `S3.3.2`, `S3.4.2`, `S3.5.2`, `S3.6.2`, and
  `S3.7.2`. These remain in the planned curriculum but are not currently runnable scenarios.
- **Estimated learning time:** 50–80 hours for the full planned curriculum.

Run `python3 scripts/check_repo.py` to validate the registered scenario tree, file references, and
shell syntax.
