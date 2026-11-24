## Step 3 — The Decision Rule, Applied

Apply the rule to three real cases. For each, say your choice, then check it with a command:

**1. You are developing an app and want live reload on save:**

```bash
docker run --rm -v /tmp/s361-bind:/code alpine:3.19 ls /code
```

```{{exec}}
```

Bind mount — you need your editor's saves visible instantly.

**2. A postgres database storing customer orders:**

Named volume — accumulating state, portability, clean permissions: exactly what volumes are for.

**3. Config file you want to hand the container read-only:**

```bash
docker run --rm -v /tmp/s361-bind/file.txt:/conf/app.conf:ro alpine:3.19 cat /conf/app.conf
```

```{{exec}}
```

Bind mount, single file, `:ro` — you own the config, the container may only read.

Inspect any container's mounts to audit it later:

```bash
docker run -d --name with-vol -v s361-vol:/data alpine:3.19 sleep 500
docker inspect with-vol --format '{{json .Mounts}}'
docker rm -f with-vol
```

```{{exec}}
```

**The rule in one sentence:** *bind what you edit, volume what accumulates, `:ro` anything the container should not change.*

### Hint

{{hint:The Mounts JSON shows Type (bind/volume), Source and Destination — the audit view of storage.}}
