## Step 1 — The Random Name Problem

Run two containers with no name:

```bash
docker run -dit alpine:3.19 sh
docker run -dit alpine:3.19 sh
```{{exec}}

Now list them:

```bash
docker ps
```{{exec}}

Docker made up two silly names for you. That works for 2 containers. With 40, it is chaos. Names are
how you and your tools say _which_ container — `docker logs`, `docker stop`, `docker exec` all take
a name.

### Hint

> **Hint:** It is fine to have Docker name throwaway test containers. The point is to notice you
> would never accept this for something real.
