## Step 4 — Close the Warehouse (Capstone Cleanup)

Look at the storage bill before shutting down — how much did your warehouse hold?

```bash
docker system df
docker exec registry du -sh /var/lib/registry 2>/dev/null
```

```{{exec}}
```

Then stop and remove it — its data lives in the volume, so a later `docker run registry:2` brings the warehouse back, full:

```bash
docker rm -f registry s381-worker
docker volume rm $(docker volume ls -q --filter name=registry) 2>/dev/null || true
```

```{{exec}}
```

You have now personally done everything a "Docker team" does daily: images, builds, compose, networks, storage, debugging, security, and a private registry. **Level 3 complete.** From here, Levels 4–7 are about doing it at scale, under attack, under load — and teaching it.

### Hint

{{hint:For the real world: registry:2 has no login by default — production registries add TLS + authentication (or a cloud registry) in front of it.}}
