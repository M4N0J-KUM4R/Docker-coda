## Situation

Last month you ran `docker pull nginx` and got nginx 1.27. Today your teammate does the same — and
gets 1.29. Same command, different software. Yesterday it worked, today it fails.

The villain is a single word: **latest**.

## Your Task

See exactly how the `latest` tag drifts, and pin your images so this can never happen to you.
