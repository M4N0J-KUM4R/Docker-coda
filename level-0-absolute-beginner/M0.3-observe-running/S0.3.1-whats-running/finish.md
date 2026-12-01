## What Actually Happened

`docker ps` shows running containers. `docker ps -a` shows all containers, including stopped.
Filters let you narrow down, and `--format` lets you customize the output.

You also saw the difference between `docker run` and `docker start`:

- `docker run <image>` creates a NEW container from the image AND starts it
- `docker start <name>` starts an EXISTING (stopped) container — it doesn't create anything

This is a common confusion. Remember: `run` is "create + start". `start` is just "start". If the
container already exists and is stopped, you want `start`, not `run`. If you `run` again, you get a
duplicate container.

## Why This Matters

Every Docker debugging session starts with `docker ps`. The question "what's running?" is the first
question you ask when something is wrong. The question "what was running?" (via `docker ps -a`) is
the second.

When you sit down at a new machine — a colleague's laptop, a server you've inherited, a CI runner —
the very first command you type is `docker ps -a`. It tells you everything that's been tried, what's
running now, and what's left over.

Filters and format strings are not "advanced" features. They are the difference between reading a
wall of text and finding what you need. Real-world machines have dozens of containers. Without
`--filter` and `--format`, you can't find anything.

## Break It

Want to see what happens when you stop one of the running containers?

```bash
docker stop observer-nginx
docker ps
docker ps -a
```

After `docker stop`, `observer-nginx` disappears from `docker ps` (because it's not running anymore)
but appears in `docker ps -a` (because it still exists, just stopped).

Start it again:

```bash
docker start observer-nginx
docker ps
```

It's back in the running list. Same container, same ID, same name. Just stopped and started again.

## Think About This

When you `docker stop observer-nginx` and then `docker start observer-nginx`, does the container
remember anything from before the stop? For example, if nginx had been writing to a log file inside
the container, would the log file still be there after the stop/start cycle?

(Hint: yes, it would. The container's filesystem persists across stop/start. We'll cover this in
detail in Level 1 — it's the foundation of why we need volumes.)

But what if you `docker rm observer-nginx` instead? Would the log file survive that?

## Challenge

Clean up all the containers from this scenario, but do it WITHOUT typing each name individually.

Use `--filter` and `--format` to get a list, then pipe it to `docker rm -f`:

```bash
# Get the list of containers whose name starts with "observer-"
docker ps -a --filter "name=observer-" --format '{{.Names}}'

# Now remove them all in one command:
docker rm -f $(docker ps -a --filter "name=observer-" --format '{{.Names}}')
```

Then verify they're all gone:

```bash
docker ps -a --filter "name=observer-"
```

Should print just the header row, no containers.

## Success Criteria

- You ran `docker ps` and saw the four running containers
- You ran `docker ps -a` and saw the stopped hello-world container too
- You restarted the hello-world with `docker start` (not `docker run`)
- You filtered by name, status, and image
- You formatted the output with `--format`
- You understand that `docker ps` only shows running; `docker ps -a` shows everything

Next up: **S0.3.2 — What Did That Container Just Do? (logs)**. You'll learn how to read what a
container said while it was running — the next most important command after `docker ps`.
