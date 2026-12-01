## What Actually Happened

- The fat image was big because of its base (`python:3.12` = full Debian) and because
  `apt-get install` added tools the app never calls.
- Switching to `python:3.12-slim` and dropping the installs kept the app identical and cut the size
  hard.
- Fewer packages also means fewer security problems to fix.

## Why This Matters

Image size is paid on every build, pull and deploy. Image contents are paid in risk. Professional
teams treat both as costs and keep both low.

## Break It

Add `RUN apt-get update` to the new Dockerfile without installing anything and rebuild. The layer
still gets cached and reused — but the habit is back. Layers remember what you did.

## Think About This

Multi-stage builds go one step further: a builder stage with all the tools, a final stage with only
the output. When would that beat slim alone?

## Challenge

Make a multi-stage version: stage 1 installs app dependencies with pip, stage 2 copies only the
installed packages and app.py. Compare with s531-slim.

## Success Criteria

- You can explain why the fat image was fat.
- You can slim an image with a `-slim` base and no extra installs.
- The app still runs from the small image.

## Next up

S5.3.2 — Run the Container Read-Only.
