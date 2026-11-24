## Situation

The reporting container died overnight. `docker ps -a` shows `Exited (137)`. A teammate says "137 means it crashed". Another says "no, someone ran docker kill". Ops says the host looks fine. Someone must say, with proof, who killed it.

## Your Task

1. Reproduce the death: run a container that dies with 137.
2. Find WHO killed it — there is a receipt in the container's state.
3. Make it survive by giving it an honest memory limit.

## How Experts Think

Exit code 137 = 128 + 9. Signal 9 is SIGKILL. Someone sent SIGKILL — and the kernel does that to containers that eat too much memory. That is called OOM (Out Of Memory).
