## Step 4 — Close the Incident

Report both directions of the bug and the chosen escape:

> "Bind-mounted source dir (uid 1001) vs app uid 1000: writes denied both ways. Fixed with build-arg UID alignment in dev; CI uses ro-bind + named volume. No 777 anywhere."

Clean up the lab:

```bash
docker volume rm s422-work 2>/dev/null; true
```

```{{exec}}
```

Bind-mount permissions are an *environment* problem — the same image needs different mount strategies in dev vs CI. Now you have a name and a fix for each.
