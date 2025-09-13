#!/usr/bin/env bash

##
## Author: Isaac Gasi <isaac.gasi@gmail.com>
##

# Import helpers functions, commands and variables.
source ./scripts/0-helpers.sh

## Building Ubiqus.me PHP 8.1 - Apache - Base Image
echo_green "Building Ubiqus.me PHP 8.1 - Apache - Base Image..."
docker build -f ./php/Dockerfile -t $CI_REGISTRY:php8.1-base-$VERSION_CONTAINER --target build-base .
