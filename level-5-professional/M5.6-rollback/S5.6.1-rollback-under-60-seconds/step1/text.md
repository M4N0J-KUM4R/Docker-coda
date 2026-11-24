The whole skill is one habit: every build gets a version tag. `latest` is not a version — it just points at whatever was built last.

```bash
docker images s561-app
docker run -d --name s561-app s561-app:v1
docker logs s561-app
```

v1 is running and tagged. Because the tag exists, v1 can always be run again — even after five more releases.

```{{exec}}
```

### Hint

{{hint:This container runs forever (sleep 3600) — that is your "production app" for this exercise.}}
