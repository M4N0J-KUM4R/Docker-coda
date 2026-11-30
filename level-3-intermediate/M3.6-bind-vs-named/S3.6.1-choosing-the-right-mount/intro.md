## Situation

You know two ways to give a container storage: `-v /host/path:/container/path` (bind mount) and
`-v name:/container/path` (named volume). Same flag, very different tools. Choosing wrong costs
hours of weird permissions and "works on my machine".

## Your Task

Run both side by side, see what each is really good at, and write the decision rule into muscle
memory.
