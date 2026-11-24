## Step 3 — Pull From Elsewhere (The Deploy Story)

Now play the deploy server: delete your local copy, then pull the image back *from your registry*:

```bash
docker rmi localhost:5000/myteam/alpine:3.19
docker pull localhost:5000/myteam/alpine:3.19
docker images | grep myteam
```

```{{exec}}
```

That pull is exactly what a production server does during a deploy — just pointed at your warehouse instead of Docker Hub. (On other machines, `localhost:5000` would be `registry.internal.mycompany.com:5000` — same commands.)

Prove the pulled image runs, then finish the story:

```bash
docker run --rm localhost:5000/myteam/alpine:3.19 cat /etc/os-release | head -2
```

```{{exec}}
```

**The full loop, mastered:** build → tag with registry address → push → (anywhere else) pull → run.

### Hint

{{hint:If a server refuses an insecure (HTTP) registry in real life, the error says "http server gave HTTP response" — the fix is daemon.json insecure-registries or TLS. Your localhost worked because Docker trusts 127.0.0.1 by default.}}
