## What Actually Happened

1. Single-stage builds keep the whole toolchain in the shipped image — ~800 MB to serve 10 lines.
2. Multi-stage builds compile in a throwaway builder stage and `COPY --from` only the artifact into
   a tiny final stage.
3. The final stage can also get its own hardening (non-root user) — build hygiene and runtime
   hygiene in one file.

## Why This Matters

Multi-stage is the standard shape of serious Dockerfiles for compiled languages — and the same
pattern slims Python/Node images too (wheels, dev dependencies and compilers stay in the builder).
Pulls get faster, attack surface shrinks, and the image you ship is the app, nothing else.

## Break It

Change `COPY --from=build /src/server /server` to copy from a stage that does not exist — build
fails with a clear error naming the stage. Also try copying the whole `/src` directory into alpine:
bigger again — only the artifact should cross.

## Think About This

- Why not just `RUN rm -rf` the toolchain in a single stage? (Layers are additive — deleted files
  still live in lower layers. Only a _fresh stage_ truly excludes them.)
- Where do your test dependencies belong? (Builder stage. The final image carries runtime needs
  only.)

## Challenge

Do the same for the Level 2 Python app: builder stage that installs requirements into a venv, final
stage `python:3.11-slim` that copies the venv and code. Compare sizes before/after — expect a solid
cut even without a compiler.

## Success Criteria

- You can write a two-stage Dockerfile from memory.
- You know only artifacts cross stages — never toolchains.

## Next up

S3.8.1 — Run your own private registry and push like the big shops.
