## Situation

You ran `hello-world` and it printed a message, then exited. Easy.

But most real services don't exit. A web server, a database, a queue — these are long-running processes. They start up and just keep running until you tell them to stop.

What happens if you `docker run` one of those?

## Your Mission

1. Run nginx (a web server) the obvious way. Watch your terminal get stuck.
2. Get your terminal back without killing nginx.
3. Run nginx the right way — in the background — and learn the `-d` flag.
4. Verify it's still running.

## What You Already Know

From S0.2.1 — Run Hello World — you already know:

- `docker run hello-world`
- `docker images`
- `docker ps -a`


## What You Need to Figure Out

What happens when the container's command never finishes? How do you get your shell back? How do you check whether the container is still running later?
