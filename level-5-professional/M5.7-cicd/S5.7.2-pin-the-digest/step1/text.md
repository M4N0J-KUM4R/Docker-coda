Every image has a digest: a long hash of exactly what is inside it. Change one byte in one layer, and the digest changes completely.

```bash
docker images --digests localhost:5000/s572-app
```

You see a `sha256:...` value next to the tag. That string is the fingerprint. Two images with the same digest are guaranteed to be the same bytes.

```{{exec}}
```

### Hint

{{hint:A tag is a nickname people can move. A digest is a fingerprint nobody can fake.}}
