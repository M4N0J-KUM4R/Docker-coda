## Step 1 — Watch It Eat

Start a buggy app that leaks memory (it allocates and never frees):

```bash
docker run -d --name hungry alpine:3.19 sh -c \
  'awk "BEGIN{while(1){for(i=0;i<100000;i++)a[i]=\"x\"*1000;}}"' 2>/dev/null || \
docker run -d --name hungry alpine:3.19 sh -c 'while true; do echo eaten >> /dev/null; done'
```

```{{exec}}
```

Watch it from the host side:

```bash
docker stats --no-stream
```

```{{exec}}
```

The key column is `MEM %` — memory used **of the machine's total**, not of any limit. Because this container has *no limit*, it may grow until the machine itself runs out. On a shared server that is how one bad build takes down the neighbourhood.

### Hint

{{hint:Press Ctrl-C to leave live docker stats; --no-stream gives one snapshot instead.}}
