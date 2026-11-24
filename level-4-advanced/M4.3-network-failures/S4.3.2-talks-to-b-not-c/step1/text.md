## Step 1 — Reproduce Both Facts

Run the two pings the ticket describes:

```bash
docker exec ct-a ping -c1 -W2 ct-b; echo "A->B: $?"
docker exec ct-a ping -c1 -W2 ct-c; echo "A->C: $?"
```

```{{exec}}
```

Exactly as reported: A→B answers, A→C fails with `bad address`. Both facts confirmed — you resist the urge to "fix" before *mapping*.

### Hint

{{hint:Echoing $? right after prints the ping exit code: 0 = answered, non-zero = failed. Cheap, objective evidence.}}
