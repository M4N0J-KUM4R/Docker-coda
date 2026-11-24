## Situation

You start the nginx web server in a container. It says "running". You open your browser… nothing. The site is up — but locked inside the container.

## Your Task

Fix it with **port mapping**: connect a door on your machine to the door inside the container. Then put everything you learned in Level 1 together — this is the capstone.

## What You Already Know

From S1.5.2 — Use a Volume So Data Survives — you already know:

- `docker volume create notes-data`
- `docker volume ls`
- `docker run -dit --name notes-app -v notes-data:/data alpine:3.19 sh`


