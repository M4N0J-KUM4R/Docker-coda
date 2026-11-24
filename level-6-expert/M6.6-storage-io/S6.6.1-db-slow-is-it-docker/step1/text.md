Layer one: the container's own writable layer. Write 50 MB and read the speed:

```bash
docker exec s661-db sh -c 'dd if=/dev/zero of=/testfile bs=1M count=50 2>&1 | tail -1'
docker exec s661-db rm /testfile
```

Note the MB/s. This is the baseline every other layer must beat — it is a plain file on the host disk, one thin layer down.

```{{exec}}
```

### Hint

{{hint:dd prints its own throughput on the last line. Copy the number into your notes before moving on.}}
