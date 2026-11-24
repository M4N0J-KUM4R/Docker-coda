## Step 1 — Ask Docker What Changed

Docker keeps a ledger of every file the container's writable layer touched:

```bash
docker diff hotfix-web
```

```{{exec}}
```

Read the little letters — they are the whole story:

- `C` = Changed (edited an existing file)
- `A` = Added (new file)
- `D` = Deleted

You should find three entries: the edited `index.html`, an added `/root/hotfix.txt`, and a deleted log. Now you know *exactly* what the "quick fix" touched — without opening the container.

### Hint

{{hint:docker diff here means "difference from the image", not the source-code diff tool with the same name.}}
