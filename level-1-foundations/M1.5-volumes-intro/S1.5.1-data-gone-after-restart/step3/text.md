## Step 3 — Where Data _Should_ Live (Preview)

You will fix this properly in the next scenario with a volume. First, name the three places data can
live:

1. **Inside the container** (writable layer) — dies with the container. Never for saved data.
2. **A named volume** — a folder Docker manages on the host, outside containers. Survives
   everything. This is the default answer.
3. **A bind mount** — a folder of _your_ machine glued into the container. Great for editing code
   during development.

Peek at volumes you already have (none yet, probably):

```bash
docker volume ls
```{{exec}}

Empty list, clean slate. In the next scenario you will create your first one and the notes will
survive a full delete.

### Hint

> **Hint:** Rule of thumb: data users care about → volume. Code you are editing → bind mount.
> Everything else → let it be throwaway.
