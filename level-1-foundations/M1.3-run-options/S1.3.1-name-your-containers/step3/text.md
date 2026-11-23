## Step 3 — Talk to a Container by Name

Names are not decoration — they are handles. Use them:

```bash
docker exec demo-web hostname
docker logs demo-web
docker stop demo-db
docker ps -a
```

```{{exec}}
```

Each command found its container instantly. No ID copying, no guessing.

Then start it again and clean up:

```bash
docker start demo-db
docker rm -f demo-web demo-db
```

```{{exec}}
```

**The habit:** anything you will touch more than once gets a `--name` (or later, a compose service name, which does the same job automatically).

### Hint

{{hint:`docker stop` is gentle (asks the app to exit); `docker rm -f` is forceful (removes even if running).}}
