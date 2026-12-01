## What Actually Happened

1. Environment variables are `KEY=value` settings given to the container at start.
2. The app inside reads them (in our case the shell read `$NAME`).
3. One image served every environment because the settings came from `docker run -e`, not from the
   build.

## Why This Matters

This pattern is everywhere: `postgres` images take `POSTGRES_PASSWORD`, web apps take `PORT`,
workers take `QUEUE_URL`. Build once, configure at run time — the backbone of the twelve-factor
style every modern team follows.

## Break It

Remove `-e NAME=Sam` and run `docker run --rm alpine:3.19 sh -c 'echo "Hello, $NAME!"'`. You get
`Hello, !` — empty. A missing setting does not crash, it silently misbehaves. That silence is why
"works on my machine" happens: your machine had the variable, the server did not.

## Think About This

- Which of these belong in the image: your app's code? the database password? the port? (Answer:
  only code and files. Ports and passwords are run-time settings.)
- Why is a password in `-e` risky? Try `docker inspect` on a running container and find it.

## Challenge

Run alpine with three variables (`-e A=1 -e B=2 -e C=3`) and print them all with `env`. Then print
just one with `sh -c 'echo $B'`.

## Success Criteria

- You can pass settings with `-e` and read them inside the container.
- You can explain "one image, many environments" in simple words.

## Next up

S1.4.1 — Walking _into_ a running container and looking around.
