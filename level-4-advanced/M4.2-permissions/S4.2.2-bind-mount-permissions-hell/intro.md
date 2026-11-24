## Situation

The sequel to S4.2.1, one level deeper: a *bind mount* of a host folder. Now the permissions on the host and the uid in the container must agree — and your host user is 1001 while the image's app is 1000. Welcome to bind-mount permission hell; there is a map out.

## Your Task

Reproduce the two-way confusion (container can't write; host can't read what it wrote), then apply the two real-world escapes.

## What You Already Know

From S4.2.1 — Permission Denied on the Data Directory — you already know:

- `docker run --rm --user 1000 -v s421-data:/data alpine:3.19 sh -c 'echo save > /data/store/order.txt'`
- `docker run --rm -v s421-data:/data alpine:3.19 ls -ln /data`
- `docker run --rm -v s421-data:/data alpine:3.19 chown -R 1000:1000 /data/store`


