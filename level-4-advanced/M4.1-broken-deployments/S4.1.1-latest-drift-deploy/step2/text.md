## Step 2 — Find the Truth in the Audit Trail

Who pushed what, when? Ask the *history* of the drifted image and your local records:

```bash
docker image inspect shop-api:latest --format '{{.Created}} {{json .RepoDigests}}'
docker history shop-api:latest | head -5
```

```{{exec}}
```

The created-time and layer list tell you *what* the tag now contains. In a real incident you would also check the registry's audit log — but the local evidence already supports the report: "tag shop-api:latest was re-pointed; the deploy did not fail randomly, it pulled new content."

Write your one-line incident cause before moving on — practice the muscle:

> "Deploys of shop-api:latest began picking up re-pushed content on <date>; root cause: unpinned tag in deploy manifest."

### Hint

{{hint:docker history shows layer-by-layer what an image contains — how you diff 'what is this thing I just pulled?'}}
