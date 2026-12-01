# Step 2 — Run nginx in the Background with `-d`

Foreground mode is fine for short-lived things like `hello-world`. For long-running services, you
want the container to run in the background while you keep using your terminal.

The flag is `-d`, short for "detached". It tells Docker: "Start the container, give me my shell
back, and let me check on it later."

## First, clean up the foreground one

If your previous nginx container is still running, stop it first:

```bash
docker rm -f my-nginx-foreground
```{{exec}}

The `-f` flag means "force" — stop it if it's running, then remove it.

## Try this

```bash
docker run -d --name my-nginx-background nginx:alpine
```{{exec}}

## Observe what happens

This time, Docker prints a long hexadecimal string and immediately returns you to your shell:

```
a1b2c3d4e5f67890abcdef1234567890abcdef1234567890abcdef1234567890ab
```

That string is the container's full ID. It's how Docker keeps track of containers internally.

Your shell is back. nginx is running. You can run other commands.

The container is doing its job — serving HTTP — you just can't see it from here. To see what's
happening, you have to actively ask Docker about it. That's Step 3.

## When you've run the command and got your shell back

Click "Next" to verify nginx is still running.

---

## Hints

### Hint 1

The command is: `docker run -d --name my-nginx-background nginx:alpine` The `-d` flag is what makes
it run in the background.

### Hint 2

If you got "Conflict. The container name ... is already in use", you forgot to remove the previous
one. Run: `docker rm -f my-nginx-background` and try again.

### Hint 3

The `-d` flag stands for "detached". Detached means "not attached to your terminal".

### Hint 4

Exact command: `docker run -d --name my-nginx-background nginx:alpine`
