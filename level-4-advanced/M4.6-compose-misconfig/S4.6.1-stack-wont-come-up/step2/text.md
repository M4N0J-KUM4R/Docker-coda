## Step 2 — Error 2: The Image That Doesn't Exist

Up again, next failure:

```bash
cd /tmp/s461 && docker compose up -d 2>&1 | tail -4
```

```{{exec}}
```

`nginx:alpine-typo: pull access denied / not found` — **error 2: a typo'd image tag.** Compose fails *this* service but may leave others running; note the partial-up state in `docker compose ps`.

Read the config the way compose sees it (your typo, in full daylight):

```bash
docker compose config | grep image
```

```{{exec}}
```

Fix the typo and up again:

```bash
sed -i 's/nginx:alpine-typo/nginx:alpine/' compose.yaml
docker compose up -d 2>&1 | tail -3
```

```{{exec}}
```

### Hint

{{hint:Pull errors name the exact image — compare it character-by-character with the registry. 'alpine-typo' will not be on Docker Hub.}}
