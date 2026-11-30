## What Actually Happened

1. Without `--name`, Docker invents a random name — fine for tests, chaos at scale.
2. `--name demo-web` gives you a stable handle for logs, exec, stop and monitoring.
3. Names are unique, so re-running the same command with the same name errors until you remove the
   old container.

## Why This Matters

Every real setup names its containers (or uses compose, which names them for you). When something
breaks at 2 a.m., `docker logs api` beats hunting through random names.

## Break It

Run `docker run -dit --name demo-web alpine:3.19 sh` while a `demo-web` already exists. Read the
error: `name "/demo-web" is already in use`. This error will visit you many times in your career —
now you know the fix: remove or rename first.

## Think About This

- Two teammates both want to name their test container `db` — on the _same_ machine. What happens?
- Compose will later solve naming by prefixing project names. Why is that useful?

## Challenge

Run three named containers (`cache`, `worker-1`, `worker-2`), stop only the workers, then remove
everything with one command using their name filter:
`docker rm -f $(docker ps -aq --filter name=worker)`.

## Success Criteria

- You name containers on purpose and can say why.
- You can stop, read logs of, and remove a container by name.

## Next up

S1.3.2 — Giving the same image different settings without rebuilding it.
