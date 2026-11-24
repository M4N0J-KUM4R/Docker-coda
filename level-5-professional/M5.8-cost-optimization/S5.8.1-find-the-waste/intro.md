## Situation

The cloud bill went up 40% this quarter. Nobody added anything. Storage is the suspect: old images, dead containers and forgotten volumes pile up quietly, and every gigabyte is billed.

## Your Task

1. Measure the waste: see what Docker is storing and what is actually used.
2. Find the three big hoarders: dead containers, dangling images, unused volumes.
3. Clean them safely and prove the space came back.

## The Big Idea

You cannot delete what you never measured. First look, then clean — and never clean blind.
