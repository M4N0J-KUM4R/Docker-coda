## Step 1 — First: The Naive (Fat) Way

Build the classic single-stage way. Create `/tmp/s371/Dockerfile`:

```bash
cat > /tmp/s371/Dockerfile <<'EOF'
FROM golang:1.22
WORKDIR /src
COPY main.go .
RUN go build -o server main.go
CMD ["/src/server"]
EOF
cat /tmp/s371/Dockerfile
```{{exec}}

One click writes the file and prints it back, so you can check it. To change a line, open the
**Editor** tab at the top of the page.

Build it and weigh:

```bash
cd /tmp/s371
docker build -t gofat:1.0 .
docker images gofat:1.0
```{{exec}}

Roughly 800 MB — to serve ten lines of Go. Why so big? The image now _permanently carries_ the
compiler, the module cache, the whole Go SDK — everything needed to _build_, though nothing will
ever build again at runtime.

### Hint

> **Hint:** Same trap as S2.2.2 (unnecessary layers make images big) but far bigger: here the junk
> IS the toolchain. Cleanup cannot fix this one.
