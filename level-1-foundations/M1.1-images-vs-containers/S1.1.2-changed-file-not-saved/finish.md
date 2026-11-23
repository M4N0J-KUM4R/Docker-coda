## What Actually Happened

1. A container gets a small **writable layer** just for itself, on top of the read-only image.
2. Every file you create or change inside goes to that writable layer — nowhere else.
3. `docker rm -f writer` deleted the container *and* its writable layer.
4. A new container from the same image starts clean, because the image was never touched.

## Why This Matters

- It explains why containers are safe to delete: you can never "corrupt" the image by using it.
- It explains why real databases in containers need **volumes** — an outside storage place that survives container deletion.
- It is why "restart the container" and "recreate the container" are very different things: a *restart* keeps the writable layer; a *remove + run* does not.

## Break It

Run `docker run -dit --name writer2 alpine:3.19 sh`, write a file inside, then just `docker stop writer2`. Now `docker start -ai writer2` — the file is still there! Stopping keeps the container (and its layer). Only *removing* destroys the writing.

## Think About This

- If your app saves user uploads inside the container, what happens on the next deploy? (They vanish.)
- Where should that data live instead? Hold that thought for Level 1, Module 5.

## Challenge

Create a container, write a file inside, stop it, start it again, and confirm the file survived. Then remove it and confirm the file is gone. You now know the exact line between "survives" and "gone".

## Success Criteria

- You can say, in simple words, why container changes disappear after `docker rm`.
- You know restart keeps data, remove does not.

## Next up

S1.2.1 — Why `docker pull nginx` can pull a *different* image than last month.
