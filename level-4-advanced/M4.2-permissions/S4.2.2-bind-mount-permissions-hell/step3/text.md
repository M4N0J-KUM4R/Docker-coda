## Step 3 — Escape 2: Copy Instead of Bind (and the Decision Rule)

When you *cannot* align uids (CI machines, security-hardened hosts, random orchestrator uids), stop binding and **copy**:

```bash
docker run --rm -v /tmp/s422-share:/src:ro -v s422-work:/work alpine:3.19 \
  sh -c 'cp -r /src/. /work/ && chown -R 1000:1000 /work'
docker run --rm -v s422-work:/work --user 1000 alpine:3.19 sh -c 'echo new-build > /work/out.txt && ls /work'
```

```{{exec}}
```

Read-only bind in (`:ro`), named volume for work, copy across, chown once. The container never needs to match your host ever again — this is how CI and production-style environments sidestep the whole class of bug.

**The full decision rule, Level 4 edition:**

- Dev with live editing → bind mount + uid alignment (Escape 1).
- CI/production/untrusted hosts → read-only bind in + named volume out (Escape 2).
- Never: root-writable bind mounts on shared machines; never: 777.

Clean up the lab:

```bash
docker volume rm s422-work
rm -f /tmp/s422-share/rootfile.txt 2>/dev/null; sudo rm -f /tmp/s422-share/rootfile.txt 2>/dev/null || true
```

```{{exec}}
```

### Hint

{{hint:The :ro on the inbound bind is the security seal — the container can read the sources but never alter them.}}
