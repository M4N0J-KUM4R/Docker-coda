## Step 2 — The One-Line Fix: USER

Build a two-line image that runs as a normal user. Create `/tmp/s341/Dockerfile`:

```bash
cat > /tmp/s341/Dockerfile <<'EOF'
FROM alpine:3.19
USER 1000
CMD ["sh", "-c", "sleep 1000"]
EOF
cat /tmp/s341/Dockerfile
```{{exec}}

One click writes the file and prints it back, so you can check it. To change a line, open the
**Editor** tab at the top of the page.

(`1000` is the first normal user's number on Linux. A name works too, but only if it exists in the
image — numbers always work.)

Build, run, and audit again:

```bash
docker build -t userapp:1.0 /tmp/s341
docker run -d --name userapp userapp:1.0
docker exec userapp whoami
docker top userapp
```{{exec}}

`whoami` may say nothing (alpine has no user named "1000"), but `docker top` shows the truth: the
process runs as user `1000`, not root. One line — whole different blast radius.

### Hint

> **Hint:** uid 1000 with no name is normal in containers. What matters is: not 0.
