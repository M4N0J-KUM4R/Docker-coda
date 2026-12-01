## Step 3 — Run It, Then Finish the Hardening

Prove the tiny image really serves:

```bash
docker run -d --name tiny-go -p 18083:8080 gotiny:1.0
sleep 1
curl -s http://localhost:18083
```{{exec}}

One click writes the file and prints it back, so you can check it. To change a line, open the
**Editor** tab at the top of the page.

`hello from a 10MB server` — from an image smaller than most node_modules folders.

One more professional touch: the alpine stage runs as root by default (S3.4!). Polish the final
stage:

```bash
cat > /tmp/s371/Dockerfile <<'EOF'
FROM alpine:3.19
RUN adduser -D appuser
USER appuser
COPY --from=build /src/server /server
CMD ["/server"]
EOF
cat /tmp/s371/Dockerfile
```{{exec}}

Rebuild as `gotiny:1.1` and check with `docker top`. Small _and_ non-root — that is a shippable
image. Clean up:

```bash
docker rm -f tiny-go
docker rmi gofat:1.0 gotiny:1.0
```{{exec}}

### Hint

> **Hint:** Go binaries are statically linked — no libraries needed at runtime. That is why alpine
> alone is enough. Python/Node apps still need their runtime in the final stage; multi-stage still
> removes build-only junk (pip build deps, compilers).
