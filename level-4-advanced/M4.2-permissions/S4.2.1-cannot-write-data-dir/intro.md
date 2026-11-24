## Situation

The app container starts, runs… and every save fails: "Permission denied" on its own data folder. It worked on your laptop. Classic Level 4 incident: the *user inside* and the *permissions outside* disagree.

## Your Task

Reproduce the denial, read ownership like a professional, and fix it properly — at build time or mount time, never with chmod 777.
