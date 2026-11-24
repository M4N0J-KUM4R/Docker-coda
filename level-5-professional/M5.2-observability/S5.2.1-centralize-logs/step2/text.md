Now collect both apps into one file. `docker logs` prints to standard output, so you can redirect it:

```bash
docker logs s521-app1 > /tmp/s521-logs/all.log 2>&1
docker logs s521-app2 >> /tmp/s521-logs/all.log 2>&1
```

The first line writes, the second one appends (`>>`). Now the whole story is in one file:

```bash
grep -c app1 /tmp/s521-logs/all.log; grep -c app2 /tmp/s521-logs/all.log
```

Both counts are above zero. One file, both apps.

```{{exec}}
```

### Hint

{{hint:2>&1 sends error output to the same place, so errors land in the file too. Forgetting it is a classic way to lose the most interesting lines.}}
