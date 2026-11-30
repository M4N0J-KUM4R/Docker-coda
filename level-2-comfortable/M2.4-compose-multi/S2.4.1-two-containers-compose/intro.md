## Situation

Your real app is not one container. It is a web app + a database + maybe a cache. Starting them one
by one with long `docker run` commands, in the right order, with the right flags — nobody wants to
type that.

## Your Task

Describe the whole app in one small file, `compose.yaml`, and bring it up and down with one command
each.
