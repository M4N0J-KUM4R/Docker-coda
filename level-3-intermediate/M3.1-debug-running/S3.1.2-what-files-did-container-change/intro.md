## Situation

Someone edited files inside a running container on production ("just a quick fix"). It works now — but nobody remembers what they touched. The next deploy will silently erase it. You must find and rescue every change before it disappears.

## Your Task

Use `docker diff` to list every file a container changed, and decide for each one: save it properly, or let it go.
