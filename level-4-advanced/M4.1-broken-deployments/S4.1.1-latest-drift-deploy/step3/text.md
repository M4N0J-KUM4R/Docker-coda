## Step 3 — Pin It Shut

Three locks, strongest first:

**Lock 1 — version tag** (good default):

```bash
docker tag alpine:3.19 shop-api:3.19
```

```{{exec}}
```

**Lock 2 — digest** (cannot move, period):

```bash
D=$(docker image inspect alpine:3.19 --format '{{index .RepoDigests 0}}')
echo "pin: alpine@$D"
docker tag alpine:3.19 shop-api:pinned
```

```{{exec}}
```

**Lock 3 — policy**: no `latest` in any deploy manifest, ever. Write it into the project's README/CI: `docker pull alpine:3.19` or `alpine@sha256:...` only.

Verify your locks:

```bash
docker image inspect shop-api:pinned --format '{{index .RepoDigests 0}}'
```

```{{exec}}
```

### Hint

{{hint:Locks 1–2 stop drift; lock 3 stops the *next* person from reopening it. All three ship together.}}
