## Situation

You need to run `docker system prune -a --volumes` (or `down -v`, or a volume rm) on a shared
machine. One flag deletes _every_ unused volume — including something important someone forgot to
name. The command is legal; the question is whether _today_ is the day it costs you a database.

## Your Task

Build and rehearse the pre-destroy ritual: inventory, backup, verify, then — and only then —
destroy.
