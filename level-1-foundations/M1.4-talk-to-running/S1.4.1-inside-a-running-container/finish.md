## What Actually Happened

1. `docker ps` shows the outside view: name, image, status, ports.
2. `docker exec -it websrv sh` starts a shell _inside_ the running container — same files, same
   network, same environment as the app.
3. Reading files inside (`/etc/app-config.txt`) revealed the app's true state, which the outside
   view hides.
4. `exec` does not touch the main process; exiting the shell leaves the app running.

## Why This Matters

`exec` is how professionals debug: check the config file that is actually loaded, test whether a
port answers from _inside_, inspect permissions. Logs tell you _what_ happened; going inside tells
you _why_.

## Break It

Run `docker exec websrv bash` — error, because nginx:alpine has no bash. Tooling differs per image:
alpine has `sh`. This trips up everyone once.

## Think About This

- `docker attach websrv` also connects to a container — but to its _main process_. Why is `exec`
  safer for poking around?
- If you fix a file with `exec`, what happens on the next redeploy? (It is a container change —
  throwaway, remember S1.1.2.)

## Challenge

Start an alpine container running `sleep 300`, exec into it, install nothing, and answer: how many
_processes_ are running inside? (`ps` — you will see sleep and your shell; a container runs only
what it must.)

## Success Criteria

- You can exec into any running container and run commands inside.
- You know exec keeps the app running and attach is not for debugging.

## Next up

S1.5.1 — The restart that ate the data.
