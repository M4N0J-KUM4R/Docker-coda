## Situation

One image, many uses. The same `alpine` image can say "hello from dev" or "hello from prod" — without building anything new. The trick is **environment variables**: little settings you hand to a container when it starts.

## Your Task

Use `-e` to configure a container at run time, and understand why real apps are built this way.

## What You Already Know

From S1.3.1 — Give Your Container a Name You Can Remember — you already know:

- `docker run -dit alpine:3.19 sh`
- `docker ps`
- `docker rm -f $(docker ps -aq --filter ancestor=alpine:3.19)`


