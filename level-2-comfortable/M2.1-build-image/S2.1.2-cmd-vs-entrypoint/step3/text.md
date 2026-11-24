## Step 3 — Which One When?

**Use `CMD` when:** any command the user could reasonably want to swap. Web servers, app containers, tools like alpine. Default behaviour, easy to override. *This is the right choice 90% of the time.*

**Use `ENTRYPOINT` when:** your image *is* one specific tool, and arguments are inputs to it — think `docker run my-backup /data`. The tool must not be replaceable by accident; only its arguments change.

**Use both when:** fixed program + default arguments the user can tune.

Clean up:

```bash
docker rmi cmd-img ep-img
```

```{{exec}}
```

### Hint

{{hint:Escape hatch: docker run --entrypoint sh image gives you a shell even in an ENTRYPOINT image — a debugging trick worth remembering.}}
