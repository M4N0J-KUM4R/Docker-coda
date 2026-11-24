Deploy v2 the usual way: stop old, start new.

```bash
docker stop s561-app && docker rm s561-app
docker run -d --name s561-app s561-app:v2
sleep 2
docker ps -a --filter name=s561-app
docker logs s561-app
```

v2 crashes on start: `Exited (1)`. This happens in real life more than anyone admits. The good news: v1 is still tagged and waiting.

```{{exec}}
```

### Hint

{{hint:Exited (1) means the process ran and failed. Exit code 137 would mean it was killed — different problem, different fix.}}
