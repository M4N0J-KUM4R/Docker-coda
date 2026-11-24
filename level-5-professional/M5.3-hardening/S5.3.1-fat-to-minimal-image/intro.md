## Situation

Your team's Python app ships in an 950 MB image. Builds take 8 minutes. A security scan found hundreds of packages inside the image — most of them the app never uses. Every extra package is extra attack surface and extra download time.

Today you shrink it. Same app, small image.

## Your Task

1. Build the "fat" image the old way and measure it.
2. Rewrite the Dockerfile with a slim base and no package junk.
3. Prove the app still works and compare the sizes.

## What You Already Know

From S5.2.2 — Expose a /metrics Endpoint and Scrape It — you already know:

- `docker run -d --name s522-app -p 8080:8080 \`
- `docker exec s522-app wget -qO- http://localhost:8080/metrics`


