## What Actually Happened

1. A container's network is its own; its open ports are invisible to your machine by default.
2. `-p 8080:80` asked Docker to build a door: your machine's 8080 forwards into the container's 80.
3. With the mount of your own HTML folder, your content was served through that door.

## Why This Matters

Every web app you will ever run in Docker — dev or production — uses exactly this. `-p` is how
anything becomes reachable. And the full command you built (image + name + port + volume) is the
same shape as real deploy commands, just smaller.

## Break It

Start a second container with `-p 8080:80`. Error: `port is already allocated`. One machine port
leads to one place. Change the left side: `-p 8081:80`. Same container port 80 on the right — the
right side rarely changes, the left side is yours to arrange.

## Think About This

- Why does the left port differ from the right? (Your machine's port space vs the container's — they
  are separate worlds.)
- `0.0.0.0:8080->80` — what does `0.0.0.0` mean? (Reachable from any network card — a security
  thought to carry into Level 3.)

## Challenge

Run **two** sites at once: `-p 8080:80` and `-p 8081:80`, each with its own page folder. Reach both
from your machine. You just did host-level routing by port — the thing real load balancers automate.

## Success Criteria

- You can publish a container port and reach it with curl or a browser.
- You can build the full Level 1 command from memory: image, --name, -e, -v, -p.

## Next up

Level 2 — building your _own_ images with Dockerfile.
