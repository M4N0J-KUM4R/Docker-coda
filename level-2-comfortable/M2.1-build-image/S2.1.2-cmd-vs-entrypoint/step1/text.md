## Step 1 — CMD Is a Default, Not a Rule

Build the CMD image and run it:

```bash
cd /tmp/s212
docker build -t cmd-img -f Dockerfile.cmd .
docker run --rm cmd-img
```

```{{exec}}
```

`hello from CMD`. Now add a word to the run command:

```bash
docker run --rm cmd-img echo goodbye
```

```{{exec}}
```

`goodbye` only. Your `echo hello from CMD` was **replaced**. That is the rule:

> `CMD` says "run this *unless* the user gives a command". Anything after the image name replaces it.

That is why `docker run alpine:3.19 ls /` (Level 0) ran `ls` — alpine's CMD stepped aside.

### Hint

{{hint:This is also why some READMEs say "docker run image" and others say "docker run image some-command" — it depends on CMD vs ENTRYPOINT.}}
