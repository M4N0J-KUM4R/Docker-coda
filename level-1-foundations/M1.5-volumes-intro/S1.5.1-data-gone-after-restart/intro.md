## Situation

A team runs a tiny note-taking app in a container. Users save notes. The server restarts. All notes gone. The developer stares at the screen: "the app said it saved!"

## Your Task

Reproduce the loss, then fix it with a **volume** — a folder that lives *outside* the container and survives everything.

## What You Already Know

From S1.4.1 — The App Is Acting Weird, Get Inside and Look — you already know:

- `docker ps`
- `docker exec -it websrv sh`
- `docker exec websrv sh -c 'cat /etc/app-config.txt'`


