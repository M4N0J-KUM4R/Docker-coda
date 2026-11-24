## Situation

You have a small Python app that works on your machine. Your teammate wants to run it. "Just install Python 3.11, then pip install flask, then…" — no. There is a better way: pack the app into an **image** so anyone can run it with one command.

## Your Task

Write your first Dockerfile, build an image from it, and run your app anywhere.

## What You Already Know

From S1.6.1 — I Can Reach It From Inside but Not From My Browser — you already know:

- `docker run -d --name weblocked nginx:alpine`
- `docker ps`
- `docker exec weblocked curl -s http://localhost:80`


