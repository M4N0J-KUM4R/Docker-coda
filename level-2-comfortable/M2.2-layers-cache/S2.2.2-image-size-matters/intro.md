## Situation

Your app is a 10-line Python script. The image is hundreds of megabytes. Every pull, every push, every deploy carries that weight.

## Your Task

Find what makes images fat, then slim one down with two easy tricks.

## What You Already Know

From S2.2.1 — Why Is Every Rebuild So Slow? — you already know:

- `docker build -t slow:1.0 .`
- `docker build -t slow:1.1 .`
- `docker build -t fast:1.0 .`


