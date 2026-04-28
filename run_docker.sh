#!/bin/bash

TEST_MODE=true

# Parse arguments
while [[ $# -gt 0 ]]; do
    case "$1" in
        --test)
            TEST_MODE=true
            ;;
        *)
            echo "Unknown option: $1"
            exit 1
            ;;
    esac
    shift
done


if [ "$TEST_MODE" = true ]; then
    echo "Cleaning test container…"
    sudo docker rm ur-agent
    sudo docker rmi ur-agent
else
    echo "Cleaning agents container…"
fi

sudo docker compose build

if [ "$TEST_MODE" = true ]; then
    echo "Launching test containers (for test)"
    sudo docker compose --profile ur up
else
    echo "Launching agents normal container"
fi