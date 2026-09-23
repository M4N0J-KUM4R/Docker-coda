# Scenario Roadmap

Flat list of all 74 scenarios across 8 levels. Each row is a scenario. Each scenario is a folder in this repo.

For the full curriculum architecture, dependency graph, testing strategy, and per-scenario file contract, see [`CURRICULUM_ARCHITECTURE.md`](./CURRICULUM_ARCHITECTURE.md).

---

## Level 0 — Absolute Beginner (6 scenarios)

| ID       | Module              | Scenario Title                                       | Test Type          |
|----------|---------------------|------------------------------------------------------|--------------------|
| S0.1.1   | M0.1 Works-on-my-machine | It Works on My Laptop, Not on the Server        | Knowledge, Guided  |
| S0.2.1   | M0.2 First-container     | Run Hello World                                  | Guided            |
| S0.2.2   | M0.2 First-container     | Run a Container in the Background                | Guided            |
| S0.3.1   | M0.3 Observe-running     | What's Running on This Machine?                  | Guided, Knowledge |
| S0.3.2   | M0.3 Observe-running     | What Did That Container Just Do? (logs)          | Guided, Knowledge |
| S0.4.1   | M0.4 Cleanup             | The Machine is Full of Junk, Clean It Up (capstone) | Guided          |

## Level 1 — Foundations (10 scenarios)

| ID       | Module                          | Scenario Title                                                          | Test Type                |
|----------|---------------------------------|-------------------------------------------------------------------------|--------------------------|
| S1.1.1   | M1.1 Images-vs-containers       | Where Did That File Come From? (image contents)                         | Knowledge, Guided        |
| S1.1.2   | M1.1 Images-vs-containers       | I Changed a File in the Container — Is It Saved?                        | Knowledge, Guided        |
| S1.2.1   | M1.2 Tags-registries            | Why Did `docker pull nginx` Pull a Different Image Than Last Month?     | Knowledge, Guided        |
| S1.2.2   | M1.2 Tags-registries            | Pin the Image by Digest, Not by Tag                                      | Knowledge, Guided        |
| S1.3.1   | M1.3 Run-options                | Give Your Container a Name You Can Remember                             | Guided                   |
| S1.3.2   | M1.3 Run-options                | Pass Configuration Without Rebuilding the Image                          | Guided                   |
| S1.4.1   | M1.4 Talk-to-running            | The App Is Acting Weird, Get Inside and Look                            | Guided, Troubleshooting  |
| S1.5.1   | M1.5 Volumes-intro              | I Restarted the Container and My Data Is Gone                           | Troubleshooting, Guided  |
| S1.5.2   | M1.5 Volumes-intro              | Use a Volume So Data Survives                                           | Guided                   |
| S1.6.1   | M1.6 Port-mapping (capstone)    | I Can Reach It From Inside but Not From My Browser                       | Troubleshooting          |

## Level 2 — Comfortable User (9 scenarios)

| ID       | Module                          | Scenario Title                                                          | Test Type                |
|----------|---------------------------------|-------------------------------------------------------------------------|--------------------------|
| S2.1.1   | M2.1 Build-image                | Package a Python App Into an Image                                       | Guided                   |
| S2.1.2   | M2.1 Build-image                | CMD vs ENTRYPOINT — Which One When?                                      | Guided                   |
| S2.2.1   | M2.2 Layers-cache              | Why Is My Build So Slow Every Time?                                      | Troubleshooting          |
| S2.2.2   | M2.2 Layers-cache              | Reorder the Dockerfile for Faster Builds                                | Challenge                |
| S2.3.1   | M2.3 Env-config                | Same Image, Different Config for Dev and Staging                         | Guided                   |
| S2.4.1   | M2.4 Compose-multi             | Run a Web App and a Database Together                                    | Guided                   |
| S2.4.2   | M2.4 Compose-multi             | Why `depends_on` Is Not Enough (startup order)                           | Troubleshooting          |
| S2.5.1   | M2.5 Container-networking (capstone) | Two Containers on the Default Bridge Can't Talk by Name            | Troubleshooting          |
| S2.5.2   | M2.5 Container-networking      | Create a Custom Network So They Can                                      | Guided                   |

## Level 3 — Intermediate Engineer (14 scenarios)

| ID       | Module                          | Scenario Title                                                          | Test Type                |
|----------|---------------------------------|-------------------------------------------------------------------------|--------------------------|
| S3.1.1   | M3.1 Debug-running              | The Container Is Running but the App Is Unresponsive                    | Troubleshooting, Incident |
| S3.1.2   | M3.1 Debug-running              | What Files Did the Container Change?                                    | Troubleshooting, Incident |
| S3.2.1   | M3.2 Logging                    | The Disk Is Full Because of Container Logs                              | Troubleshooting, Incident |
| S3.2.2   | M3.2 Logging                    | Forward Container Logs to a File with the Local Driver                  | Troubleshooting, Incident |
| S3.3.1   | M3.3 Resource-limits            | One Container Ate All the RAM, Everything Else Crashed                  | Troubleshooting          |
| S3.3.2   | M3.3 Resource-limits            | Set Limits So This Doesn't Happen Again                                 | Guided                   |
| S3.4.1   | M3.4 Security-basics            | Why Is Your Container Running as Root?                                  | Guided                   |
| S3.4.2   | M3.4 Security-basics            | Drop Every Capability You Don't Need                                    | Challenge                |
| S3.5.1   | M3.5 Networks-deep              | Use Host Networking and Understand the Trade-off                       | Challenge                |
| S3.5.2   | M3.5 Networks-deep              | Isolate Two Services on Different Networks                              | Guided                   |
| S3.6.1   | M3.6 Bind-vs-named              | Bind Mount the Source Code for Live Reload                              | Troubleshooting          |
| S3.6.2   | M3.6 Bind-vs-named              | Why Can't the Container Write to the Bind-Mounted Directory?            | Guided                   |
| S3.7.1   | M3.7 Multi-stage                 | Your Go Image Is 800MB, Make It 20MB                                    | Challenge                |
| S3.7.2   | M3.7 Multi-stage                 | Build a Static Binary Image from Scratch                                | Challenge                |
| S3.8.1   | M3.8 Registries (capstone)      | Run Your Own Private Registry and Push to It                            | Guided                   |

## Level 4 — Advanced Engineer (12 scenarios)

| ID       | Module                          | Scenario Title                                                          | Test Type                |
|----------|---------------------------------|-------------------------------------------------------------------------|--------------------------|
| S4.1.1   | M4.1 Broken-deployments         | The Deployment Worked Yesterday and Fails Today (image:latest drift)    | Troubleshooting, Incident |
| S4.1.2   | M4.1 Broken-deployments         | The Container Starts and Immediately Exits — Why?                       | Troubleshooting, Incident |
| S4.2.1   | M4.2 Permissions                | The App Can't Write to Its Data Directory                               | Troubleshooting, Incident |
| S4.2.2   | M4.2 Permissions                | Bind Mount Permissions Hell                                             | Troubleshooting, Incident |
| S4.3.1   | M4.3 Network-failures           | The Web App Can't Reach the Database                                    | Troubleshooting, Incident |
| S4.3.2   | M4.3 Network-failures           | Container A Can Talk to B but Not to C — Why?                           | Troubleshooting, Incident |
| S4.4.1   | M4.4 Resource-exhaustion        | Containers Are Dying Randomly — Find the OOM Killer                      | Incident, Troubleshooting |
| S4.4.2   | M4.4 Resource-exhaustion        | One Service Is Starving the Others of CPU                              | Troubleshooting          |
| S4.5.1   | M4.5 Volume-corruption           | The Container Is Gone but the Volume Still Has Data — Rescue It         | Incident, Challenge     |
| S4.5.2   | M4.5 Volume-corruption           | Back Up a Volume Before Destroying It                                   | Challenge                |
| S4.6.1   | M4.6 Compose-misconfig          | The Compose File Looks Right but the Stack Won't Come Up                | Troubleshooting, Incident |
| S4.7.1   | M4.7 Vulnerabilities (capstone) | Scan Your Image, Find 200 CVEs, Fix the Top 5                           | Challenge                |

## Level 5 — Professional (14 scenarios)

| ID       | Module                          | Scenario Title                                                          | Test Type                |
|----------|---------------------------------|-------------------------------------------------------------------------|--------------------------|
| S5.1.1   | M5.1 Health-restart             | The Process Is Running but the App Is Hung — Add a Health Check          | Guided, Challenge        |
| S5.1.2   | M5.1 Health-restart             | Choose the Right Restart Policy for a Web Server vs a Worker            | Guided, Challenge        |
| S5.2.1   | M5.2 Observability              | Centralize Logs From All Containers in a Stack                          | Guided, Challenge        |
| S5.2.2   | M5.2 Observability              | Expose a /metrics Endpoint and Scrape It                                 | Guided, Challenge        |
| S5.3.1   | M5.3 Hardening                   | Convert a Fat Python Image Into a Distroless One                         | Challenge                |
| S5.3.2   | M5.3 Hardening                   | Run the Container Read-Only                                              | Challenge                |
| S5.4.1   | M5.4 Secrets                     | Stop Putting Passwords in the Dockerfile                                | Challenge                |
| S5.5.1   | M5.5 Zero-downtime              | Deploy a New Version Without Dropping a Single Request                  | Challenge                |
| S5.5.2   | M5.5 Zero-downtime              | Rolling Update with Health Gate                                          | Challenge                |
| S5.6.1   | M5.6 Rollback                    | The New Version Is Broken — Roll Back in Under 60 Seconds               | Incident                 |
| S5.7.1   | M5.7 CICD                        | Build and Push on Every Commit to dev                                    | Challenge                |
| S5.7.2   | M5.7 CICD                        | Sign Your Image with Cosign                                              | Challenge                |
| S5.8.1   | M5.8 Cost-optimization (capstone)| Your Docker Bill Is Too High — Find the Waste                           | Challenge                |

## Level 6 — Expert (8 scenarios)

| ID       | Module                          | Scenario Title                                                          | Test Type                |
|----------|---------------------------------|-------------------------------------------------------------------------|--------------------------|
| S6.1.1   | M6.1 Crashes                     | The Service Has Crashed Three Times in the Last Hour. Nobody Knows Why.  | Incident                 |
| S6.1.2   | M6.1 Crashes                     | Exit Code 137 — What Does That Even Mean?                               | Incident                 |
| S6.2.1   | M6.2 Net-perf                    | Container-to-Container Latency Doubled Overnight. Diagnose It.            | Incident                 |
| S6.3.1   | M6.3 Memory-leak                 | Memory Usage Climbs Steadily Over 6 Hours. Host OOMs Eventually.         | Incident                 |
| S6.4.1   | M6.4 Intermittent                | One in Ten Requests Fails. Reproduce It Locally.                         | Incident                 |
| S6.4.2   | M6.4 Intermittent                | The Compose Stack Comes Up Fine 80% of the Time. Find the Race.          | Incident                 |
| S6.5.1   | M6.5 Cascades                    | The Database Was Slow, Then Everything Died. Reconstruct the Cascade.    | Incident                 |
| S6.6.1   | M6.6 Storage-IO (capstone)      | The Database Container Is Slow. Is It Docker's Fault?                    | Incident                 |

## Level 7 — Master (1 capstone scenario)

| ID       | Module            | Scenario Title     | Test Type |
|----------|-------------------|--------------------|-----------|
| S7.1.1   | M7.1 Capstone     | Build It           | Capstone  |

---

## Totals

- 8 levels
- 45 modules
- 74 scenarios
- Estimated learning time: 50–80 hours
- Estimated production time (writing all scenarios): ~Phase 2 through Phase 9

---

## Status

| Phase | Status     |
|-------|------------|
| 1     | Architecture — done (commit `fa303b0`) |
| 1.5   | Audit of legacy scenarios — done (commit `2c4abf9`) |
| 1.75  | Archive legacy to `legacy/`, update architecture to per-step verify layout — done |
| 2     | Level 0 scenarios — done (6 scenarios written, syntax-checked) |
| 3     | Level 1 scenarios — pending |
| 4     | Level 2 scenarios — pending |
| 5     | Level 3 scenarios — pending |
| 6     | Level 4 scenarios — pending |
| 7     | Level 5 scenarios — pending |
| 8     | Level 6 scenarios — pending |
| 9     | Level 7 capstone — pending |
| 10    | Polish + mentor guide — pending |
