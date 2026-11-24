Prove the slim app still works, and check one more good habit — the new Dockerfile installs nothing and copies only one file:

```bash
docker run --rm s531-slim
```

You should see the hello line.

Now look at your new Dockerfile:

```bash
cat /tmp/s531-app/Dockerfile
```

Two lines of build logic. Nothing to scan, nothing to patch, fast to pull on every server.

```{{exec}}
```

### Hint

{{hint:Small is not just about disk. Smaller images mean faster deploys, fewer CVEs to fix, and less to attack.}}
