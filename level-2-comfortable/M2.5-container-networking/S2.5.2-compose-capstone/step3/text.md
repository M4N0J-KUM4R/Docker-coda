## Step 3 — The Whole Test: Destroy Everything

Strike the entire stack — containers *and* network:

```bash
docker compose down
docker compose up -d
```

```{{exec}}
```

New containers, new network. Read the note again:

```bash
docker compose exec db psql -U postgres -t -A -c "SELECT * FROM notes;"
```

```{{exec}}
```

`milk, eggs`. Still there. Containers died; the volume lived. Note what `down` did *not* delete — named volumes survive `down` (only `down -v` removes them; that command deserves respect).

You built, end to end: a multi-container app, config, networking by name, persistent storage, one file, one command. **Level 2 complete.**

Tear down when done: `docker compose down` (keep the volume; or `down -v` to reset the lab).

### Hint

{{hint:If you ran down -v, the table is gone — that is the lesson too: -v deletes data on purpose.}}
