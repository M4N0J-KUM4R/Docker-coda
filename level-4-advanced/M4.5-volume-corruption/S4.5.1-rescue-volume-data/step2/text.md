## Step 2 — Sort Salvage From Garbage

Look inside each file to see what survived:

```bash
docker run --rm -v s451-data:/data:ro alpine:3.19 sh -c \
  'head -c 200 /data/customers/order-1001.txt; echo; echo ---; cat /data/customers/order-1002.txt; echo ---; cat /data/schema.version; echo ---; cat /data/deploy.log'
```

```{{exec}}
```

The verdict: `order-1001.txt` holds random bytes (destroyed), `order-1002.txt` and `schema.version` are intact, `deploy.log` is garbage — and evidence of the cause.

Copy the survivors out *now*, before anything else happens:

```bash
docker run --rm -v s451-data:/data:ro -v s451-rescue:/rescue alpine:3.19 \
  sh -c 'mkdir -p /rescue/customers && cp /data/customers/order-1002.txt /data/schema.version /rescue/customers/ 2>/dev/null; cp /data/schema.version /rescue/'
docker run --rm -v s451-rescue:/r alpine:3.19 ls -laR /r
```

```{{exec}}
```

Survivors are safe in a separate volume. Whatever happens next, you cannot lose more than you have already lost.

### Hint

{{hint:Rescue to a *different* volume, never a folder inside the damaged one — do not triage inside the crime scene.}}
