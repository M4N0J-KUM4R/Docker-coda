Run a normal container and write a file inside it:

```bash
docker run -d --name s532-rw busybox:latest sleep infinity
docker exec s532-rw sh -c 'echo attacker-was-here > /etc/important-file'
docker exec s532-rw cat /etc/important-file
```{{exec}}

The write worked. Anyone inside the container can change anything, including system files next to
your app.

### Hint

> **Hint:** This is the default. Nobody chose it — it is just what Docker does unless you say
> otherwise.
