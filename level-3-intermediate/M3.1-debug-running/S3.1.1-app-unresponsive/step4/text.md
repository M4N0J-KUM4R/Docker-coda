## Step 4 — Triage Ends: Restart and Report

Diagnosis done, the incident procedure is: restart the service to restore service, keep the evidence, report the cause.

```bash
docker restart shop-api
sleep 2
docker logs --tail 2 shop-api
```

```{{exec}}
```

Same lock message? The restart did not cure it (it rarely cures real bugs) — but *you* now know the failure mode precisely: "app deadlocks waiting for lock before binding 8080; restart does not help; needs code fix." That sentence is what a senior engineer hands to the app team.

Close the incident cleanly:

```bash
docker rm -f shop-api
```

```{{exec}}
```

**Your triage card, for life:** 1) logs → 2) processes → 3) port probe → 4) restart → 5) report cause with evidence.

### Hint

{{hint:Never delete the container before capturing logs — docker rm destroys them. docker logs shop-api > incident.log first.}}
