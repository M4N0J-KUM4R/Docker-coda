## Situation

You know two ways to give a container storage: `-v /host/path:/container/path` (bind mount) and `-v name:/container/path` (named volume). Same flag, very different tools. Choosing wrong costs hours of weird permissions and "works on my machine".

## Your Task

Run both side by side, see what each is really good at, and write the decision rule into muscle memory.

## What You Already Know

From S3.5.1 — Design Your Own Network Topology — you already know:

- `docker network create frontend-net`
- `docker run -d --name db --network backend-net alpine:3.19 sleep 1000`
- `docker run --rm --network frontend-net alpine:3.19 ping -c1 db`


