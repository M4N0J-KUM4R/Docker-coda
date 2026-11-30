## Situation

Logs tell you stories. Numbers tell you trends. Your manager asks: "How many orders did we make this
hour? Is that normal?" You have no answer. The app knows the number, but nothing reads it out.

The fix is a `/metrics` page: the app writes its own numbers there, and a machine reads them every
few seconds. That is how Prometheus-style monitoring works.

## Your Task

1. Serve a `/metrics` page from a container.
2. Add a new counter to it.
3. Scrape it every few seconds into a history file.
