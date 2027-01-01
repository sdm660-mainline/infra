#!/bin/sh
docker container run \
    --detach \
    --restart unless-stopped \
    --tty \
    --privileged \
    --name="actions-runner" \
    --privileged \
    --volume /home/runner:/home/runner \
    --volume /dev:/dev \
    --volume /run/docker.sock:/run/docker.sock \
    "actions-runner"
