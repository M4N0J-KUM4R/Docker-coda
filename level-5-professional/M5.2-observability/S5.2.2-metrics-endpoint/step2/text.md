The app just learned to take payments. Add that counter to the metrics page. Edit `/tmp/s522-site/metrics` and add this line at the bottom:

```
payments_total 4
```

Then read the page again:

```bash
wget -qO- http://localhost:8080/metrics
```

The new counter is already there. No restart needed — httpd serves whatever is in the folder. This is the whole idea of monitoring: the app publishes numbers, anyone can read them.

```{{exec}}
```

### Hint

{{hint:You can edit the file with any editor, for example: echo "payments_total 4" >> /tmp/s522-site/metrics}}
