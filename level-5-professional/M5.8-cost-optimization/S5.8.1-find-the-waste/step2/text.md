Now find each hoarder precisely:

```bash
docker ps -a --filter status=exited --format '{{.Names}} {{.Status}}'
docker images -f dangling=true
docker volume ls -f dangling=true
docker system df -v | head -30
```{{exec}}

- exited containers: stopped, using disk, doing nothing.
- dangling images: builds that lost their tag — invisible in `docker images`, still on disk.
- dangling volumes: data with no container attached (careful: check it is really junk first).

### Hint

> **Hint:** docker system df -v shows every item with its size — the detail view behind the summary.
