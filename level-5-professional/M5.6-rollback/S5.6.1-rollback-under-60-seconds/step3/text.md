Roll back. Because v1 was tagged, this is one command. Time yourself — the goal is under 60 seconds:

```bash
date
docker rm -f s561-app
docker run -d --name s561-app s561-app:v1
date
docker logs s561-app
```

`serving version: v1` in the log means production is safe again. Users never saw a root-cause analysis — they saw the old version come back fast.

```{{exec}}
```

### Hint

{{hint:Do NOT debug the v2 bug during an incident. Roll back first, debug later, in calm.}}
