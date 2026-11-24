## Step 3 — Fix by Design (Not by Drilling a Hole)

The question is never "how do I force A to reach C" but "who *should* reach whom". Two valid answers:

**Answer 1 — they should talk (A is an api, C is its database):** connect A to net-y:

```bash
docker network connect net-y ct-a
docker exec ct-a ping -c1 -W2 ct-c; echo "A->C: $?"
```

```{{exec}}
```

**Answer 2 — they should NOT talk (C is a private store; the ticket was a feature request, not a bug):** then nothing to fix — but document the boundary. Test it stays true:

```bash
docker run --rm --network net-x alpine:3.19 ping -c1 -W2 ct-c 2>&1 | tail -1
```

```{{exec}}
```

Still unreachable, by design. A senior engineer's contribution here is often *refusing the hole* and explaining the wall.

### Hint

{{hint:Every docker network connect is a design decision. In production, prefer declaring it in compose/k8s files over ad-hoc connects.}}
