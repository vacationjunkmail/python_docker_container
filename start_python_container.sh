#!/usr/bin/env bash

CONTAINER="python-env"
IMAGE=$(docker images --format "{{.Repository}}:{{.Tag}}" | grep python-env | head -n 1)

if docker ps --filter "name=${CONTAINER}" --filter "status=running" | grep -i ${CONTAINER} > /dev/null; then
  echo "${CONTAINER} is already running"
  exit 0
fi

if ! docker image inspect ${IMAGE} > /dev/null 2>&1; then
  echo "No ${IMAGE} image found. Run build_and_run.sh"
  exit 1
fi

if docker container inspect ${CONTAINER} > /dev/null 2>&1; then
  echo "Starting ${CONTAINER}"
  #./start_python_container.sh
  docker start ${CONTAINER}
  exit 0
fi
