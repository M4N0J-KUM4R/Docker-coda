## What Actually Happened

1. Containers join private networks with their own addresses.
2. A built-in DNS server inside each network turns names into current addresses.
3. Different networks are isolated — a container on another network cannot even resolve your name.

## Why This Matters

- It explains the config pattern `db:5432` you see in every real project.
- It explains why "-p" (publishing ports) is the _only_ door from your machine into a container.
- It is the first line of container security: put the database on its own network and nobody
  uninvited can knock.

## Break It

Run the client with `docker run --rm alpine:3.19 ping s251-web` (no --network). It gets the
_default_ network — no name book entry, "bad address". Most "my app can't reach the database"
stories end here: wrong network, not broken app.

## Think About This

- Compose made this automatic — service names resolved with zero setup. What network did it create?
  (`docker network ls` — there is one named after the project.)
- Why is "just publish every port" a bad habit? (Every published port is a door from the outside;
  publish only what the outside truly needs.)

## Challenge

Rebuild the lab with two networks: `frontend` and `backend`. Put a web container on _both_ (docker
network connect). From the web container, reach a second container on backend, and show that a third
container on frontend-only cannot. You just designed a real network topology.

## Success Criteria

- You can explain private networks, DNS-by-name and isolation in simple words.
- Your app configs use service names, never container IPs.

## Next up

S2.5.2 — Capstone: a full web app + database + volume in compose.
