## Step 1 — Stop the Bleeding

Rule zero of data incidents: **nothing else touches the volume until triage is done.** Every running container using it is a risk (it may write, rotate, vacuum):

```bash
docker ps -a --filter volume=s451-data --format '{{.Names}}'
```

```{{exec}}
```

Stop anything listed (in this lab, nothing is running yet — on a real server this is where you stop the app *before* the next write). Also snapshot your options before acting:

```bash
docker run --rm -v s451-data:/data:ro alpine:3.19 ls -laR /data
```

```{{exec}}
```

Note the `:ro` — **read-only from the first look**. You inspect the scene without moving anything.

### Hint

{{hint:Mount with :ro by default in any data triage. If a command does not need to write, do not let it.}}
