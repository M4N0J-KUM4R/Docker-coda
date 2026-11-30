# The Illusion of Isolation (Namespaces)

When you start a container, it thinks it is the only thing running on the machine (PID 1).

### Your Mission

1.  Run a process in the background on the Host:
    ```bash
    sleep 1000 &
    ```{{exec}}
2.  List processes on the Host:

    ```bash
    ps aux | grep sleep
    ```{{exec}}

    _You see it, right?_

3.  Now, launch a container named `iso-test` in the background and check processes inside it:

    ```bash
    docker run -d --name iso-test alpine sleep infinity
    docker exec iso-test ps aux
    ```{{exec}}

    _Can the container see the `sleep 1000` process?_ NO.

    You only see the container's own processes (PID 1 is sleep).
