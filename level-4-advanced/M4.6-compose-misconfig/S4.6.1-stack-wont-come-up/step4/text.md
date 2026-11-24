## Step 4 — The Compose Debugging Ladder

Distill the ladder, then close the lab:

```
STACK WON'T COME UP — IN ORDER
1. docker compose config        (parse: YAML/syntax/interpolation errors)
2. up and READ the error        (each message names its service)
3. port conflicts?              docker ps --format '{{.Names}}\t{{.Ports}}'
4. image errors?                pull access denied/not found → check spelling + registry login
5. dependency stuck?            docker compose ps → healthcheck honest? → fix check or fix app
6. only then: logs              docker compose logs <service>
```

Clean up:

```bash
docker compose down
docker rm -f s461-squatter
```

```{{exec}}
```

Three bugs, three error classes — ports, images, health gates — each announcing itself if you read in order instead of guessing.

### Hint

{{hint:compose validates more than it looks like: with --lint (newer versions) it also warns on unused/odd keys. Run it in CI to catch typos before deploy.}}
