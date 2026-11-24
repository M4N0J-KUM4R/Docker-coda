Clean, targeted first, then the safe sweep:

```bash
docker rm s581-dead1 s581-dead2
docker container prune -f
docker image prune -f
docker volume rm s581-old-data
docker system df
```

Compare with your step 1 numbers — the reclaimable space dropped. `prune` commands only touch things that are already unused, so they are safe; a full `docker system prune -a` also removes images not currently in use, which can hurt — use it only when you know what it will delete.

```{{exec}}
```

### Hint

{{hint:In production, schedule prunes — but never on machines that keep images for rollback (previous scenario!).}}
