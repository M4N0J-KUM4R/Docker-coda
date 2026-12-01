## Step 4 — Destroy, But On Purpose

Now delete — each thing _by name_, with intent:

```bash
docker volume rm s452-cache        # rebuildable junk: safe
```{{exec}}

And the precious one — which you may _keep_, since deleting it serves nothing. The ritual's point:
you delete _because you decided to_, never because a flag swept it up.

If the machine truly needs `prune -a --volumes`, do it in your _own_ time window, right after the
inventory+backup ritual, and say so in the team channel first.

Final state check and cleanup:

```bash
docker volume ls --format '{{.Name}}' | grep s452 || echo "all s452 volumes retired"
docker volume rm s452-orders 2>/dev/null || true
rm -rf /tmp/s452-backups
```{{exec}}

**The ritual, final form:** inventory → backup → verify → restore-rehearsal → destroy by name →
announce. It costs five minutes; the shortcut has cost companies their data.

### Hint

> **Hint:** Blast-radius thinking: by-name deletes touch what you chose. Sweep flags (prune, -v,
> --all) touch whatever qualifies _today_.
