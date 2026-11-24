## Step 2 — Evidence Trick 2: Override the Command to Get a Shell

You cannot exec into a stopped container. The standard move: *override* the command with a shell and poke around inside the same image:

```bash
docker rm -f crasher
docker run --rm -it --entrypoint sh crash-a
```

```{{exec}}
```

Look around:

```bash
ls /          # inside the override shell
cat /nonexistent-config 2>&1; exit
```

```{{exec}}
```

Same file system the crash saw — and the missing file confirmed by your own eyes. This trick works on *any* exiting image, including ones you did not build.

Try the second broken image — a different disease:

```bash
docker run --name crasher2 crash-b; docker inspect crasher2 --format 'exit: {{.State.ExitCode}}'
```

```{{exec}}
```

Exit `0`, logs say "done, bye": the app *succeeded and quit*. Not a crash — a design error: a container's main process must keep running (a server, a worker). An image whose CMD prints and exits is a bug in the image, not in Docker.

### Hint

{{hint:Exit 0 + instant exit = 'nothing long-running'. Exit 1 = real crash. Same symptom, opposite diagnoses.}}
