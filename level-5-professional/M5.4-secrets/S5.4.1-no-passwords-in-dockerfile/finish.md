## What Actually Happened

- An `ENV` line in a Dockerfile puts a value inside the image — forever, in every copy of that
  image.
- Anyone who can pull the image can read it with one `docker inspect`.
- With `--env-file`, the password goes to the container at run time. The image stays clean.

## Why This Matters

Images get copied, pushed and shared. You cannot un-leak a baked-in secret — rotating the password
does not remove it from old images. Secrets that stay out of the image can be rotated in seconds.

## Break It

Put the password back in the Dockerfile, rebuild, and inspect. The secret is back in the image. One
line of Dockerfile undid all the safety.

## Think About This

Where do your team's passwords live today? If the answer is "in a Dockerfile, a docker-compose.yml
or a shell script in git", you have this exact leak. Next step: a real secrets manager.
