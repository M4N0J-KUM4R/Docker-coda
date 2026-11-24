## Situation

Same app, same restart — but this time the notes survive. The trick: a **named volume**, a folder Docker keeps on the machine itself, outside every container.

## Your Task

Create your first volume, glue it into a container, and then try your hardest to destroy the data. You will fail — and that is the point.

## What You Already Know

From S1.5.1 — I Restarted the Container and My Data Is Gone — you already know:

- `docker run -dit --name notes-app alpine:3.19 sh`
- `docker rm -f notes-app`
- `docker volume ls`


