#!/bin/bash
DOCKER_GID=$( grep docker /etc/group | cut -d ':' -f 3 )
docker build \
	--build-arg docker_gid=$DOCKER_GID \
	-t actions-runner \
	-f Dockerfile.x64 \
	.
