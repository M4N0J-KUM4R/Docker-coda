Before ANY command that builds something: write the plan. Create /tmp/s711-app/PLAN.md and answer,
in your own words:

- Which image will I build, from what base?
- Which network do the containers share?
- Where does data live so it survives restarts?
- Which port does the world use?
- How will I KNOW it is healthy?

Five honest sentences beat one beautiful diagram you copied. You will be held to this plan in
step 6.

There is no single command that writes a plan for you — that is the point. Use the **Editor** tab
(top of the page) to create and edit the file, or create it in the terminal by pasting this, then
replacing each line with your own sentence (run it again after each edit):

```bash
mkdir -p /tmp/s711-app
cat > /tmp/s711-app/PLAN.md <<'EOF'
image:
network:
volume:
port:
health:
EOF
cat /tmp/s711-app/PLAN.md
```{{exec}}

### Hint

> **Hint:** There is no verify command for thinking. Write it — the next steps check the plan was
> real.
