## What Actually Happened

1. `CMD` provides the default command; anything after the image name in `docker run` replaces it
   entirely.
2. `ENTRYPOINT` fixes the command; run-time words then replace `CMD` (the arguments).
3. Together: `ENTRYPOINT` = program, `CMD` = default arguments.

## Why This Matters

Wrong choice here confuses users of your image: a web app on ENTRYPOINT cannot be overridden easily;
a CLI tool on CMD loses its behaviour when someone adds an argument. Reading `docker inspect`
Entrypoint/Cmd fields tells you instantly how any image will behave — useful when debugging "why did
my flag become the whole command?"

## Break It

Make an image with `ENTRYPOINT ["echo"]` only, no CMD. `docker run img` prints an empty line;
`docker run img hi` prints hi. Without CMD there are no defaults at all — the user must supply
everything.

## Think About This

- Why do official database images use ENTRYPOINT? (So `docker run postgres --max-connections=200`
  passes flags to the database, not replaces it.)
- What does `docker run --rm -it --entrypoint sh myapp:1.0` do to your app image? (Shell inside —
  great for debugging.)

## Challenge

Build a "greeter" image: ENTRYPOINT ["echo", "Hello,"], CMD ["world"]. Run it plain, then with your
name. Then override just for one run with `--entrypoint` and make it say something rude to test the
escape hatch.

## Success Criteria

- You can predict exactly what `docker run image args` does for any image by reading its
  CMD/ENTRYPOINT.
- You can pick the right one for your own images.

## Next up

S2.2.1 — Why is my build so slow every time?
