#!/bin/sh
docker build -t alpine-kbuilder:latest -f Dockerfile.alpine .

# copy tag as 3.25
docker image tag alpine-kbuilder:latest alpine-kbuilder:3.25

# add tags for potential publishing (this does not publish anything yet)
docker image tag alpine-kbuilder:latest minlexx/alpine-kbuilder:latest
docker image tag alpine-kbuilder:3.25   minlexx/alpine-kbuilder:3.25

# check what we have
docker image ls
