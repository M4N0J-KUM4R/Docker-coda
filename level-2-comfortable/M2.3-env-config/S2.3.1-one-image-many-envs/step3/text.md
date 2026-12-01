## Step 3 — The Configuration Map

Here is where each kind of setting belongs — this table is the professional answer:

| Kind of setting           | Where it lives                     | Example                |
| ------------------------- | ---------------------------------- | ---------------------- |
| Sensible defaults         | `ENV` in the Dockerfile            | `APP_MODE=development` |
| Per-deployment settings   | `-e` / `--env-file` / compose env  | `APP_GREETING`, `PORT` |
| Secrets (passwords, keys) | secret stores, never images or git | `DB_PASSWORD`          |

Check your memory of Level 1's warning — look inside the image for its settings:

```bash
docker image inspect env-app:1.0 --format '{{json .Config.Env}}'
```{{exec}}

Anything you had put in `ENV` is right there for anyone who has the image. Defaults fine — secrets
never.

### Hint

> **Hint:** In Level 3 you will meet docker secrets and better places for passwords; for now the
> rule is: secrets stay out of images, Dockerfiles and git.
