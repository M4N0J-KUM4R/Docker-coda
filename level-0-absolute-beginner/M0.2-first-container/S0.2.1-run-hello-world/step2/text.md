# Step 2 — What Just Happened?

Three things happened in that one command:

## 1. Docker looked for the image locally

When you said `docker run hello-world`, Docker first checked: "Is there an image called
`hello-world` on this machine?" The answer was no (or maybe yes if you've done this before).

## 2. Docker pulled the image from Docker Hub

Docker Hub is the default public registry. When an image isn't found locally, Docker automatically
pulls it from Docker Hub (unless you configure it otherwise). The pull looked like:

```
Unable to find image 'hello-world:latest' locally
latest: Pulling from library/hello-world
```

The `:latest` part is a tag. If you don't specify a tag, Docker assumes `:latest`. We'll come back
to that — it's important later.

## 3. Docker ran the image

Once Docker had the image, it created a container from it and ran the container's default command.
For `hello-world`, that command prints the welcome message and exits.

## The image vs the container — a quick mental model

This is the single most important distinction in Docker:

- **Image** = a packaged thing. Like a photograph. It doesn't do anything by itself. It just sits
  there.
- **Container** = a running instance of an image. Like a person in the photograph come to life,
  doing things.

One image can produce many containers. Just like one photograph can be printed many times. Each
print is independent — they all came from the same photograph, but each one is its own physical
thing.

You can check this. List the images on your machine:

```bash
docker images
```{{exec}}

You'll see `hello-world` listed. Now list containers (including stopped ones):

```bash
docker ps -a
```{{exec}}

You'll see one or more containers that were created from `hello-world`. Each `docker run` created a
new container, even though they all came from the same image.

## When you're ready

Click "Next" to wrap up.

---

## Hints

### Hint 1

Run `docker images` (or `docker image ls` — same command, different name) to see all images on your
machine.

### Hint 2

Run `docker ps -a` to see all containers, including stopped ones. The `-a` flag means "all", not
just running ones.

### Hint 3

You should see `hello-world` in the images list, and at least one container in the `docker ps -a`
list that was created from `hello-world`.

### Hint 4

The commands are `docker images` and `docker ps -a`. Run both and look at the output.
