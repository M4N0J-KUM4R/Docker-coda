## Step 2 — Named Volume: Docker's Own Drawer

A named volume is a folder **Docker manages** in its own area. Create and use one:

```bash
docker volume create s361-vol
docker run --rm -v s361-vol:/data alpine:3.19 sh -c 'echo "volume data" > /data/inside.txt'
docker run --rm -v s361-vol:/data alpine:3.19 cat /data/inside.txt
```{{exec}}

A _different container_ read it — data outlives containers, as you learned in Level 1. But note what
you cannot do: there is no host path for you to browse. Docker keeps it in
`/var/lib/docker/volumes/...` — its territory, with its rules (and its permission handling: fresh
volumes get the container user's uid, no host-user dance).

Compare the two honestly:

|                               | Bind mount           | Named volume            |
| ----------------------------- | -------------------- | ----------------------- |
| You edit from the host editor | instant              | no                      |
| Survives containers           | yes                  | yes                     |
| Portable across machines      | no (path must exist) | yes (Docker creates it) |
| uid/permission surprises      | common               | rare                    |
| Typical use                   | live code editing    | databases, state        |

### Hint

> **Hint:** Neither is "better". Bind for things you edit, volumes for things that accumulate.
