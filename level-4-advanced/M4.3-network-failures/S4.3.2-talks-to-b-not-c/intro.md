## Situation

Strange ticket: "Container A can reach container B, but not container C. All on the same machine. Networking is broken!" Three containers, one works, one doesn't — a puzzle that defeats guesswork and rewards method.

## Your Task

Map the real relationships (who shares which network with whom), find the asymmetry, and fix it — then learn the *right* way to see all of this at once.

## What You Already Know

From S4.3.1 — The Web App Can't Reach the Database — you already know:

- `docker exec web-1 ping -c1 -W2 db-1`
- `docker inspect web-1 --format '{{range $k,$v := .NetworkSettings.Networks}}{{$k}} {{end}}'`
- `docker network create shop-backend`


