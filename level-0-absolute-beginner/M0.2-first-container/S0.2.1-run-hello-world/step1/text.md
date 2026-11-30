# Step 1 — Run the hello-world Image

The image is called `hello-world`. It's published on Docker Hub. Your machine probably doesn't have
it yet. Let's see what happens.

## Try this

```bash
docker run hello-world
```{{exec}}

That's it. One command.

## Observe what happens

The first line you'll see is something like:

```
Unable to find image 'hello-world:latest' locally
latest: Pulling from library/hello-world
```

That's Docker telling you: "I don't have this image on this machine, so I'm going to fetch it from
Docker Hub." Then it downloads the image (very small — about 13KB) and runs it.

After the download, you'll see the welcome message:

```
Hello from Docker!
This message shows that your installation appears to be working correctly.

To generate this message, Docker took the following steps:
 1. The Docker client contacted the Docker daemon.
 2. The Docker daemon pulled the "hello-world" image from the Docker Hub.
    (amd64)
 3. The Docker daemon created a new container from that image which runs
    the executable that produces the output you are currently reading.
 4. The Docker daemon streamed that output to the Docker client, which
    sent it to your terminal.

To try something more ambitious, you can run an Ubuntu container with:
 $ docker run -it ubuntu bash

...
```

The container printed the message and immediately exited. It did its job and stopped.

## When you've seen the output

Click "Next" to talk about the three things that just happened.

---

## Hints

### Hint 1

The command is exactly `docker run hello-world`. There are no flags needed.

### Hint 2

If you see "permission denied", your user isn't in the docker group. Prefix with `sudo` or add your
user to the docker group.

### Hint 3

If you see "Cannot connect to the Docker daemon", Docker isn't running. On Killercoda it is already
up — wait a few seconds and try again.

### Hint 4

Run: `docker run hello-world`
