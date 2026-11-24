## Situation

Quick audit question: which user is running your containers? For most images the answer is `root` — the all-powerful account. If an attacker escapes the app, they escape *as root*. The fix is one line; knowing *why* is the lesson.

## Your Task

Check who your containers run as, then build an image that runs as a normal user — and feel where it bites.
