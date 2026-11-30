## What Actually Happened

You ran `docker run hello-world`. Docker:

1. Looked for the `hello-world` image locally — not found
2. Pulled it from Docker Hub (the default public registry)
3. Created a container from that image
4. Ran the container's default command, which printed a welcome message
5. The container exited immediately when its command finished

You also saw the difference between an **image** (a packaged thing) and a **container** (a running
instance of that image). One image can produce many containers, just like one photograph can be
printed many times.

## Why This Matters

Almost every Docker workflow starts with `docker run <something>`. Whether it's `docker run nginx`,
`docker run postgres`, `docker run redis`, or `docker run my-custom-app`, the pattern is the same:

- If the image isn't local, Docker pulls it from a registry
- Docker creates a container from the image
- The container runs the image's default command
- When the command exits, the container stops (but doesn't disappear — `docker ps -a` will show it)

Understanding this loop — pull, create, run, exit — is the foundation everything else in Docker is
built on.

## Break It

You can prove to yourself that the image and the container are different things.

Remove all the stopped hello-world containers:

```bash
docker rm $(docker ps -aq --filter "ancestor=hello-world")
```

Then check the image is still there:

```bash
docker images
```

The image is still on your machine, even though all the containers are gone. That's the photograph
vs print analogy again. Removing prints doesn't destroy the photograph.

You can run the image again:

```bash
docker run hello-world
```

It works immediately this time, because the image is already local. No pull needed.

## Think About This

The `hello-world` container printed a message and exited. But what if you ran an image whose command
doesn't exit — like a web server that runs forever? Would `docker run nginx` ever return you to your
shell?

(Hint: try it. `docker run nginx` will "hang" — but it's not broken. We'll fix that hang in the next
scenario.)

## Challenge

Pull two more images without running them:

```bash
docker pull alpine
docker pull nginx
```

Then list your images:

```bash
docker images
```

You should see three images: `hello-world`, `alpine`, `nginx`. Notice the size column — `alpine` is
around 7MB, `nginx` is around 190MB. Different images carry different amounts of stuff. Alpine is a
tiny Linux distribution. nginx is a full web server.

You'll use both of these in upcoming scenarios. Don't delete them.

## Success Criteria

- You ran `docker run hello-world` and saw the welcome message
- You saw Docker pull the image automatically when it wasn't local
- You understand that an image is a packaged thing, and a container is a running instance of that
  image
- You saw the difference between `docker images` (lists images) and `docker ps -a` (lists
  containers)

Next up: **S0.2.2 — Run a Container in the Background**. You'll learn what happens when an image's
command doesn't exit — and how to get your shell back without killing the container.
