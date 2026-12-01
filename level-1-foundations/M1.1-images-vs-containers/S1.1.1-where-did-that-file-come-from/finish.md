## What Actually Happened

1. `docker run alpine:3.19 ls /` found the _alpine_ image (version 3.19) in Docker's local store.
2. Docker unpacked that image as a read-only snapshot of files and started a **container** on top of
   it.
3. Inside that container, `ls /` listed the image's own files — `/bin`, `/etc`, `/usr` — which
   belong to Alpine, not to your machine.
4. When the command ended, the container stopped.

## Why This Matters

Almost every confusing Docker moment later comes back to this one idea:

- "Why does my program behave differently in the container?" → different files (the image's files,
  not yours).
- "Where is this tool coming from?" → from the image.
- "Why is it small/big?" → the image only carries the files that were packed into it.

**Image = packed files. Container = those files, running.** That is the whole secret.

## Break It

Try `docker run alpine:3.19 bash --version`. It works — Alpine carries `bash`? Actually try
`docker run alpine:3.19 python3 --version`. It fails: `exec: "python3": executable file not found`.
Python was never packed into this image. The image does not have the file, so the container cannot
run it.

## Think About This

- Your laptop also has an `ls` in `/usr/bin/ls`. Why did the container _not_ use it? Because a
  container only sees its own image's files.
- If images are read-only snapshots, how did anything ever write a file? (Next scenario!)

## Challenge

Run `docker run alpine:3.19 ls /etc` and find a file called `alpine-release`. Print its contents
with `cat`. You just read a file that exists only inside the image.

## Success Criteria

- You can explain image vs container in one sentence, in your own words.
- You can list what images you have with `docker images`.
- You can read any file inside an image with `docker run image cat /path/to/file`.

## Next up

S1.1.2 — "I changed a file in the container — is it saved?" (Why the answer is _no_, and what that
saves you from.)
