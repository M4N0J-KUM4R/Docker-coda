## Step 2 — Go Inside with docker exec

Open a shell inside the running container:

```bash
docker exec -it websrv sh
```

```{{exec}}
```

Your prompt changed — you are inside now. Confirm it:

```bash
hostname
ls /usr/share/nginx/html
```

```{{exec}}
```

That `index.html` is nginx's web page — the files of the image, not your machine's files. This is the boundary you learned in Module 1: you are looking at *the container's* file system.

Exit back with `exit` (the container keeps running — `exec` does not stop it).

### Hint

{{hint:-it means: interactive (-i) with a terminal (-t). Without it you could not type into the shell. `sh` because nginx:alpine has no bash.}}
