## Situation

Your small stack has two containers: one takes orders, one takes payments. A customer says their order vanished. You ask the order team for their logs. They ask the payment team. Each one sends a different file. Nobody can see the full story of one customer in one place.

You cannot fix what you cannot see together. Today you build one place where all the logs land.

## Your Task

1. Run the two app containers and make them print log lines.
2. Collect both containers' logs into one file.
3. Follow the live logs from both apps in one stream.

## What You Already Know

From S5.1.2 — Choose the Right Restart Policy for a Web Server vs a Worker — you already know:

- `docker run -d --name s512-web --restart always busybox:latest sleep infinity`
- `docker kill s512-web`
- `docker ps --filter name=s512-web`


