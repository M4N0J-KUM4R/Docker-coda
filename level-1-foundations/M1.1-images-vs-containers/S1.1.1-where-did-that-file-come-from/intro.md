## Situation

You just ran a container with `docker run alpine ls /`.
A list of files appeared. But wait — this machine never installed Alpine Linux.
Where did that `ls` command come from? Where did those files come from?

## Your Task

Look inside a Docker image. Find out that an image is just a **folder full of files**, packed and ready to run. Nothing magic.

By the end you will be able to answer this question yourself:

> "An image is a snapshot of files. A container is that snapshot, running."
