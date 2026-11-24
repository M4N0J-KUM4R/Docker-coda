## Situation

A customer calls: the shop is down. The container says "running", but the app inside answers nothing. You are the on-call engineer. Time to triage like one.

## Your Task

Use the professional order of checks — logs, processes, ports, probe — to find why a running container is silent.

## What You Already Know

From S2.5.2 — Capstone: Full Stack in Compose — you already know:

- `docker-compose up -d`
- `docker-compose exec app sh -c \`
- `docker-compose exec db psql -U postgres -c "SELECT * FROM notes;"`


