Run the same container again, but read-only:

```bash
docker run -d --name s532-ro --read-only busybox:latest sleep infinity
docker exec s532-ro sh -c 'echo attacker-was-here > /etc/important-file'
```{{exec}}

The write fails with "Read-only file system". The container runs fine — it just cannot be changed.

Try writing to /tmp. It fails too, because even /tmp is read-only now. That is the problem the next
step fixes.

### Hint

> **Hint:** --read-only flips the whole container file system to read-only. Anything the app must
> write needs its own place.
