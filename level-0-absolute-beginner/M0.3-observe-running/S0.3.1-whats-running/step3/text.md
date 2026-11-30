# Step 3 — Filter and Format the Output

In real environments, you'll have dozens of containers. `docker ps -a` becomes a wall of text. You
need to filter it.

## Filter by name

```bash
docker ps -a --filter "name=observer-alpine"
```{{exec}}

This shows only containers whose name contains "observer-alpine" — i.e., both `observer-alpine-1`
and `observer-alpine-2`.

## Filter by status

```bash
docker ps -a --filter "status=exited"
```{{exec}}

This shows only stopped containers. Useful when you want to clean up.

## Filter by image

```bash
docker ps -a --filter "ancestor=alpine:3.19"
```{{exec}}

This shows only containers created from the `alpine:3.19` image.

## Format the output

Sometimes you don't want the whole table. You just want names, or just IDs. The `--format` flag lets
you customize:

```bash
docker ps -a --format '{{.Names}}'
```{{exec}}

Outputs just the container names, one per line:

```
observer-nginx
observer-redis
observer-alpine-1
observer-alpine-2
observer-hello
```

Or with more info:

```bash
docker ps -a --format 'table {{.Names}}\t{{.Status}}\t{{.Image}}'
```{{exec}}

Outputs a clean custom table:

```
NAMES                STATUS                          IMAGE
observer-nginx       Up 5 minutes                    nginx:alpine
observer-redis       Up 5 minutes                    redis:alpine
observer-alpine-1    Up 5 minutes                    alpine:3.19
observer-alpine-2    Up 5 minutes                    alpine:3.19
observer-hello       Exited (0) 5 minutes ago        hello-world
```

## Try a real-world example

List the names of all stopped containers, ready to be removed:

```bash
docker ps -a --filter "status=exited" --format '{{.Names}}'
```{{exec}}

This is what you'll type before `docker rm $(docker ps -aq --filter "status=exited")` — which
removes all stopped containers in one go. (Don't run that yet — we'll do it in the next scenario.)

## When you've tried the filters and formats

Click "Next" to wrap up.

---

## Hints

### Hint 1

Filters use `--filter "key=value"`. Common keys: `name`, `status`, `ancestor` (image).

### Hint 2

Format uses Go template syntax. `{{.Names}}` is the names column. `{{.Status}}` is the status
column. Prefix with `table ` to get headers.

### Hint 3

You can combine multiple filters: `docker ps -a --filter "status=exited" --filter "name=observer"`.

### Hint 4

Try this real-world example:

```
docker ps -a --filter "status=exited" --format 'table {{.Names}}\t{{.Image}}'
```
