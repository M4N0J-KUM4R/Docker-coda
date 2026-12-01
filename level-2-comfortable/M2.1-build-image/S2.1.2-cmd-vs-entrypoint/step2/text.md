## Step 2 — ENTRYPOINT Is a Rule With a Parameter Slot

Create `Dockerfile.entrypoint` in /tmp/s212 with:

```bash
cat > /tmp/s212/Dockerfile.entrypoint <<'EOF'
FROM alpine:3.19
ENTRYPOINT ["echo", "hello from ENTRYPOINT to"]
CMD ["you"]
EOF
cat /tmp/s212/Dockerfile.entrypoint
```{{exec}}

One click writes the file and prints it back, so you can check it. To change a line, open the
**Editor** tab at the top of the page.

Build and run it plain:

```bash
docker build -t ep-img -f Dockerfile.entrypoint .
docker run --rm ep-img
```{{exec}}

`hello from ENTRYPOINT to you` — ENTRYPOINT ran, and CMD filled the empty slot at the end. Now add a
word:

```bash
docker run --rm ep-img teammate
```{{exec}}

`hello from ENTRYPOINT to teammate`. The ENTRYPOINT **stayed**; your word replaced only CMD. Now the
two-word rule is complete:

> `ENTRYPOINT` = the fixed command. `CMD` = its changeable last part (the arguments).

### Hint

> **Hint:** Try running ep-img with a full name: docker run --rm ep-img Sam — see how only the last
> word changes.
