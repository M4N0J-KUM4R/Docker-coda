## Step 3 — Peek Inside the Image's Files

An image is just files. So you can walk around inside it like any folder. Run these one by one:

```bash
docker run alpine:3.19 cat /etc/os-release
```

```{{exec}}
```

That prints Alpine's "name tag" — proof the files really belong to Alpine, not to this machine.

Now look at what programs the image carries:

```bash
docker run alpine:3.19 ls /bin
```

```{{exec}}
```

A short list — Alpine is tiny (about 5 MB). A `ubuntu` image would have hundreds of files here. Same idea, more files.

**The mental model, in one sentence:**

> `docker run image command` = "take this packed folder of files, start it, run this command from *inside it*."

### Hint

{{hint:`cat` prints a file. `/etc/os-release` is a small text file where Linux distros describe themselves.}}
