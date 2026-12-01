## What Actually Happened

1. Each Dockerfile instruction produces a layer; unchanged layers are reused (`CACHED`).
2. A changed layer invalidates every layer after it.
3. Putting dependency install before the code copy means code edits no longer trigger reinstalls.

## Why This Matters

Build speed decides how fast your team can ship. The reorder trick is the single highest-value
Dockerfile improvement — it takes two minutes and saves minutes on every build for every teammate
and every CI run, forever.

## Break It

Move `RUN pip install` _after_ `COPY . .` again and watch builds go slow. Also try a truly
cache-busting line, like `RUN date` — it never caches, because its result changes every time.

## Think About This

- Why is `RUN apt-get update && apt-get install -y pkg` in one line a habit? (Two RUN lines cache
  the update separately, and an old cached update later gives "package not found".)
- The cache is also a security topic: an old cached layer can keep an old, vulnerable library
  forever.

## Challenge

Time it: `time docker build -t fast:1.0 /tmp/s221` before and after touching app.py. Note the
difference. Now imagine that saved on 40 CI runs a day.

## Success Criteria

- You can explain layers and the invalidation rule in simple words.
- Your Dockerfiles copy dependencies first and code last.

## Next up

S2.2.2 — Why is my image 900 MB when the app is 5 MB?
