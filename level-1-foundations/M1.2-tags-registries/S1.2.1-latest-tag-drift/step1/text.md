## Step 1 — What a Tag Is

An image name has two parts: `name:tag`.

```bash
docker images
```

```{{exec}}
```

Look at `alpine:3.19`. The name is `alpine`, the tag is `3.19`. The tag says **which version of the files** this image holds.

Now the trap. When you write a name *without* a tag:

```bash
docker pull alpine
```

```{{exec}}
```

Docker quietly adds `:latest`. Run `docker images` again and you will see a new row: `alpine   latest`.

**In simple words:** `latest` does not mean "newest". It just means "the image the publisher *pointed at* today". They can move that pointer any day. Your teammate pulling "alpine" next month may get different files than you got today.

### Hint

{{hint:Nothing broke yet. This step is about *seeing* that an untagged pull silently becomes a pull of the moving `latest` tag.}}
