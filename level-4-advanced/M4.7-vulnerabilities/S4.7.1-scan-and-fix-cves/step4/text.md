## Step 4 — Make It Continuous

One-off scans rot. Wire the loop:

1. **CI gate:** scan on every build; fail on *new* critical CVEs (`docker scout cves --exit-code` or trivy `--severity CRITICAL --exit-code 1`).
2. **Scheduled rebuilds:** base images move weekly — rebuild and rescan weekly, even with no code change.
3. **Pin + update on purpose:** digest-pinned bases (S4.1) plus a bot/CI job that bumps the digest when a fresh scan is clean.

Try the CI-gate pattern by hand:

```bash
docker scout cves legacy-app:2.0 --exit-code 1 >/dev/null 2>&1 && echo "GATE: FAIL" || echo "GATE: PASS"; true
```

```{{exec}}
```

Close the lab:

```bash
docker rmi legacy-app:1.0 legacy-app:2.0
```

```{{exec}}
```

**Level 4 complete.** You have now run the full advanced-incident gauntlet: drift, crashes, permissions, networks, resources, data rescue, config bugs, and vulnerabilities — every one with the same shape: *evidence, cause, fix, prevention.*

### Hint

{{hint:'New critical' gates matter more than 'any CVE' gates — old findings never clear and teams learn to ignore red. Signal beats noise.}}
