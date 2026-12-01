## What Actually Happened

1. `ENV` bakes defaults into the image; `-e` and `--env-file` override them per run.
2. One image serves dev, test and prod — only the run-time settings differ.
3. Image settings are public to anyone with the image, so secrets never go in `ENV`, Dockerfiles or
   git.

## Why This Matters

This is the twelve-factor "config in the environment" rule every modern platform follows. It is why
the same exact image that passed tests is the one that ships — only the settings change — and why
"works in staging" can finally mean something.

## Break It

Run with `--env-file` while `-e APP_MODE=override` is also present: the `-e` wins. Layer order
(image ENV → env-file → -e) is worth knowing when a setting mysteriously "doesn't apply".

## Think About This

- A teammate puts `ENV API_KEY=sk-...` in a Dockerfile and pushes it to the company registry. Who
  can now read that key, and how do you fix it? (Rotate the key — it is already out.)
- Why is `--env-file` better than a long run command? (Reviewable in git, same for every run, no
  typos in commands.)

## Challenge

Add `ENV PORT=5000` to the Dockerfile, make app.sh print `$PORT`, rebuild as 1.1, and run it twice:
once with the default, once with `-e PORT=6000`. Both work, one image.

## Success Criteria

- You know ENV vs -e vs --env-file and when to use each.
- You never put secrets in an image or Dockerfile.

## Next up

S2.4.1 — Two containers, one file: docker-compose.
