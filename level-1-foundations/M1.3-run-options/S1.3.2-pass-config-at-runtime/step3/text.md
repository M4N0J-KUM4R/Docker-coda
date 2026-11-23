## Step 3 — Keep Settings Out of the Image

Why bother? Imagine baking settings *into* the image instead: you would need one image per environment — `myapp-dev`, `myapp-test`, `myapp-prod` — and rebuilding all of them for every small change.

With environment variables you need **one image**, and the run command carries the differences:

```bash
# dev
docker run -dit --name greeter -e MODE=dev alpine:3.19 sleep 1000
docker exec greeter sh -c 'echo "mode is $MODE"'
# prod
docker run --rm -e MODE=prod alpine:3.19 sh -c 'echo "mode is $MODE"'
```

```{{exec}}
```

Clean up:

```bash
docker rm -f greeter
```

```{{exec}}
```

**The rule:** an image holds *code and files*; the environment holds *settings*. Never mix them.

(One warning for later: secrets like passwords in `-e` are visible in `docker inspect` — in Level 3 you will learn the safer ways.)

### Hint

{{hint:`sleep 1000` keeps the container alive so you can exec into it — a common testing trick.}}
