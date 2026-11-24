## Situation

The scanner found something ugly. Your app's Dockerfile has a database password written right inside it:

```
ENV DB_PASSWORD=<old-leaked-password>
```

Worse: the image is on the company registry, and anyone who can pull the image can read that password with one `docker inspect`. Rotating the password is not enough — it stays baked into every old image too.

## Your Task

1. See the leak with your own eyes: a password baked into an image.
2. Run the app with a rotated password from an env file instead.
3. Prove the new image holds no secrets at all.

## What You Already Know

From S5.3.2 — Run the Container Read-Only — you already know:

- `docker run -d --name s532-rw busybox:latest sleep infinity`
- `docker run -d --name s532-ro --read-only busybox:latest sleep infinity`
- `docker rm -f s532-ro`


