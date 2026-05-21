#!/bin/bash

echo "PATH=$PATH"
which docker

DOCKER=/usr/local/bin/docker

CURRENT_TIME=$(date +%H:%M)
START_TIME="00:55"
STOP_TIME="20:00"

CONTAINER_ID=$($DOCKER ps -aq --filter ancestor=nginx)

LOCK_FILE="/tmp/scheduler.lock"

echo "Current time: $CURRENT_TIME"

# prevent repeated execution
if [ -f "$LOCK_FILE" ]; then
    echo "Already executed once"
fi

if [ "$CURRENT_TIME" = "$START_TIME" ]; then
    if ! $DOCKER ps | grep -q $CONTAINER_ID; then
        echo "START"
        $DOCKER start $CONTAINER_ID
    else
        echo "Already running"
    fi

elif [ "$CURRENT_TIME" = "$STOP_TIME" ]; then
    echo "STOP"
    $DOCKER stop $CONTAINER_ID

else
    echo "No action needed"
fi

