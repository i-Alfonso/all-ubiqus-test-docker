#!/usr/bin/env bash

##
## Author: Isaac Gasi <isaac.gasi@gmail.com>
##

# Import helpers functions, commands and variables.
source ./scripts/0-helpers.sh

sh ./scripts/docker-build-php-base.sh
sh ./scripts/docker-build-php-dev.sh
