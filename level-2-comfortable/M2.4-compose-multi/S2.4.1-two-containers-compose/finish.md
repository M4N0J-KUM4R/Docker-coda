## What Actually Happened

1. `compose.yaml` describes every service: images, ports, environment — your `docker run` flags
   written down.
2. `docker-compose up -d` creates the whole set (a _project_), on its own private network.
3. `down` removes the set; editing the file and `up` again recreates only what changed.

## Why This Matters

Compose is how real local development looks: the entire stack in one reviewable file that lives in
git. New teammate runs two commands (`git clone`, `docker-compose up`) and has the full app. The
same file shape scales up later to production orchestrators.

## Break It

Change the port to `"80:80"` while something else holds port 80, and `up` again — compose reports
the bind error clearly. Also try `docker-compose up -d web` — starts just one service. And
`docker-compose logs -f cache` for live logs.

## Think About This

- Why does compose prefix container names with the project? (Different projects on one machine never
  fight over the name "web".)
- Where does the database data live in a compose app? (You know the answer: a named volume — add one
  in the next scenario.)

## Challenge

Add a third service `viewer` using `alpine:3.19` with `command: sleep 1000`, up it, and
`docker-compose exec viewer ping -c1 web` — it resolves! (Next module explains why.) Then `down`.

## Success Criteria

- You can write a compose file with two services, a port and an environment.
- You use up/down/logs/ps as your daily loop.

## Next up

S2.5.1 — Why could the viewer ping the web service? Container networking, explained.
