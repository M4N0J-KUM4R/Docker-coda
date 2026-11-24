No instructions this time. Start where every incident starts: what is the state of the world?

```bash
docker ps -a --filter name=s611
docker inspect -f '{{.State.Status}} exit={{.State.ExitCode}}' s611-payments
```

Write down, in one line, what you now know: the container exists, it is not running, and it exited with a code. The code is a clue, not an answer.

```{{exec}}
```

### Hint

{{hint:Exited (1) usually means "the program decided to stop". Exited (137) would mean "something killed it". Different disease, different doctor.}}
