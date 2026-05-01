#!/usr/bin/env bash

CONTAINER="python-env"
NETWORK="kafka-net"

# Check if kafka-net (network) is up
if ! docker network ls --format '{{.Name}}' | grep -q "^${NETWORK}"; then
  echo "Docker network '${NETWORK}' does not exist"
  echo "Create the network and run again"
  echo "go to kafka_demo and run ./build_and_run.sh"
  exit 1
fi


# No need for a while loop or wait because they are all blockers
echo "Bringing down ${CONTAINER}"
docker compose down -v
echo "removing ${CONTAINER} image"
docker rmi python-env
echo "building ${CONTAINERg}"
docker compose build --no-cache
echo "starting ${CONTAINER}"
docker compose up -d
