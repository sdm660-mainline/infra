#!/bin/sh
docker container run \
    --detach \
    --restart unless-stopped \
    --privileged \
    --name="actions-runner" \
    --volume /home/runner:/home/runner \
    --volume /dev:/dev \
    --volume /run/docker.sock:/run/docker.sock \
    "actions-runner"
