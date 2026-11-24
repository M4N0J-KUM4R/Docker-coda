Follow the lead. The app checks its config file — go read the file:

```bash
cat /tmp/s611-app/config.env
cat /tmp/s611-app/app.sh
```

Compare, letter by letter: the config says `PAYMENTS_RETYR`, the app needs `PAYMENTS_RETRY`. A typo, made by a human, days ago, sleeping until today. Fix it and restart:

```bash
sed -i 's/PAYMENTS_RETYR=/PAYMENTS_RETRY=/' /tmp/s611-app/config.env
docker rm -f s611-payments
docker run -d --name s611-payments -v /tmp/s611-app:/tmp/s611-app s611-payments
sleep 2 && docker ps --filter name=s611-payments && docker logs s611-payments
```

Still running after a few seconds is your proof.

```{{exec}}
```

### Hint

{{hint:The fix is done when the service stays up past the point where it used to die — not when the typo is gone.}}
