#!/bin/sh
# --mount type=bind,src=<host-path>,dst=<container-path>
docker container run \
	--interactive \
	--tty \
	--privileged \
	--rm \
	--name="test-runner" \
	--privileged \
	--mount type=bind,src=/storage/runner,dst=/home/runner \
	--volume /dev:/dev \
	--volume /run/docker.sock:/run/docker.sock \
	"actions-runner" \
	/bin/bash
