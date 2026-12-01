# Breaking In (Exec & Inspect)

The container `confused-app` is running, but it's not working right. We suspect a configuration
issue.

### Your Mission

1.  **Inspect** the container to see its Environment Variables:

    ```bash
    docker inspect confused-app | grep Env -A 5
    ```{{exec}}

    _Do you see `DB_HOST=wronghost`? That looks suspicious._

2.  **Exec** into the container to double-check from the inside:

    ```bash
    docker exec -it confused-app sh
    ```{{exec}}

    _(You are now inside the container)_

3.  Print the environment variable:

    ```sh
    echo $DB_HOST
    ```{{exec}}

4.  Exit the container:

    ```sh
    exit
    ```{{exec}}

5.  **Fix it!** Launch a new container named `happy-app` with the correct host:

    ```bash
    docker run -d --name happy-app -e DB_HOST=correcthost alpine sleep infinity
    ```{{exec}}

6.  **Check** the container to see Updated Environment Variables:
    ```bash
    docker inspect happy-app | grep Env -A 5
    ```{{exec}}
    _Do you see `DB_HOST=correcthost`? That looks good._
