## Situation

Someone edited files inside a running container on production ("just a quick fix"). It works now — but nobody remembers what they touched. The next deploy will silently erase it. You must find and rescue every change before it disappears.

## Your Task

Use `docker diff` to list every file a container changed, and decide for each one: save it properly, or let it go.

## What You Already Know

From S3.1.1 — Running but Unresponsive — you already know:

- `docker logs shop-api`
- `docker top shop-api`
- `docker stats --no-stream shop-api`


