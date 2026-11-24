## Step 2 — The Magic Is DNS

How did the name `s251-web` turn into an address? Docker runs a tiny **name book** (a DNS server) inside each private network. Containers ask it: "who is s251-web?" and it answers with the current address.

See it yourself:

```bash
docker run --rm --network s251net alpine:3.19 nslookup s251-web
```

```{{exec}}
```

An address like `172.18.0.2`. Now the professional habit: **apps should use names, not addresses.** If the web container restarts it may get a new address — but the name always follows it. Ask any HTTP server on the network by name:

```bash
docker run --rm --network s251net curlimages/curl:latest -s http://s251-web/
```

```{{exec}}
```

That fetched nginx's page — your app would do exactly this to reach its database: `db:5432`, name and port, no IPs anywhere in your config.

### Hint

{{hint:This is why compose service names work as hostnames — compose puts all services on one network and the name book knows them.}}
