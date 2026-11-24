## Step 2 — Multi-Stage: Build in One Image, Ship in Another

Replace `/tmp/s371/Dockerfile` with:

```
FROM golang:1.22 AS build
WORKDIR /src
COPY main.go .
RUN go build -o server main.go

FROM alpine:3.19
COPY --from=build /src/server /server
CMD ["/server"]
```

```{{exec}}
```

**Read it simply:** two `FROM`s = two stages. The first (nicknamed `build`) compiles the program inside the fat image — then is thrown away. The second starts from tiny alpine and copies *only the binary* out of the builder with `COPY --from=build`. The compiler never enters the final image.

Build and weigh:

```bash
docker build -t gotiny:1.0 .
docker images | grep -E 'gofat|gotiny'
```

```{{exec}}
```

From ~800 MB to ~15 MB. Same program.

### Hint

{{hint:AS build names the stage; --from=build reaches into it. Stages are throwaway rooms; only what you copy out survives.}}
