The kernel leaves a receipt in the container state:

```bash
docker inspect -f 'oom={{.State.OOMKilled}} exit={{.State.ExitCode}}' s612-victim
```

`oom=true` is the confession: the kernel killed the container because it broke the memory limit. On the host, you can also see the kernel's own log: `dmesg | grep -i -E 'oom|killed process'` (add sudo if your user cannot read it).

```{{exec}}
```

### Hint

{{hint:oom=true + exit 137 together = "killed by the kernel for memory". No human was involved.}}
