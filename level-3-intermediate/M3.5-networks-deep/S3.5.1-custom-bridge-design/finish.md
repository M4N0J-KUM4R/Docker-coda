## What Actually Happened

1. Custom bridge networks are walls you create on purpose; each has its own DNS name book.
2. A container on two networks is a gatekeeper — the only path between the walls.
3. Published ports are doors to the host; the db had none, so no path in existed at all.

## Why This Matters

Network topology is the skeleton of container security. "Can the database be reached from the
internet?" must be answerable by design, not by hope — and with separate networks it is _no_ by
construction. The same shape scales up: DMZ, private subnets, zero-trust all build on this picture.

## Break It

Connect the db to frontend-net "just to test" — the wall now has a hole, and the stranger's ping
succeeds. Walls only work when nobody makes exceptions. `docker network disconnect frontend-net db`
repairs it.

## Think About This

- Compose expresses this design with a `networks:` block — one service can list two networks. Which
  of your past projects deserved this treatment?
- Why is `--network container:X` (the sidecar trick) _not_ the same as a shared bridge? (Shared
  namespace: they become one network identity — powerful, and easy to abuse.)

## Challenge

Rebuild this exact topology in compose: services `api` (networks: frontend-net, backend-net), `db`
(backend-net only), `frontend` (frontend-net, ports 8082:80). Verify with
`docker-compose exec api ping db` and a failed ping from a scratch container. Then `down`.

## Success Criteria

- You can build a two-wall design by hand and explain each piece.
- You know which containers deserve doors (published ports) — as few as possible.

## Next up

S3.6.1 — Bind mounts vs named volumes: choosing the right storage for each job.
