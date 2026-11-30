## Situation

To build a Go program you need the whole Go toolchain (hundreds of MB). To _run_ it you need… just
the program (a few MB). Most Dockerfiles keep both — and pay on every pull for the rest of time.

## Your Task

Build a real Go binary in a fat "builder" image, ship only the binary into a tiny final image, and
weigh the difference.
