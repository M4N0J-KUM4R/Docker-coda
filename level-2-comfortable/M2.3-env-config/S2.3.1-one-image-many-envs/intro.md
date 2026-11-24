## Situation

In Level 1 you passed single settings with `-e`. Real apps need more: a set of settings per environment (dev, test, prod), defaults in the image, and *no* secrets baked in. Time to do environment configuration like a professional.

## Your Task

Build an image with sensible defaults, then override everything per environment without ever rebuilding.
