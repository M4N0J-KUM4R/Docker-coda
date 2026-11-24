## Situation

The sequel to S4.2.1, one level deeper: a *bind mount* of a host folder. Now the permissions on the host and the uid in the container must agree — and your host user is 1001 while the image's app is 1000. Welcome to bind-mount permission hell; there is a map out.

## Your Task

Reproduce the two-way confusion (container can't write; host can't read what it wrote), then apply the two real-world escapes.
