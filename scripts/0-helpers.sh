#!/usr/bin/env bash

##
## Author: Isaac Gasi <isaac.gasi@gmail.com>
##

## Helpers

### Colors
RED="\033[0;31m"
GREEN="\033[0;32m"
ORANGE="\033[0;33m"
NC="\033[0m" # No Color

### Helper functions
echo_green () {
  echo -e "\n\n $GREEN ==> $1 $NC \n\n"
}

echo_red () {
  echo -e "\n\n $RED ==> $1 $NC \n\n"
}

echo_orange () {
  echo -e "\n\n $ORANGE ==> $1 $NC \n\n"
}

### Load Env Vars
FILE_ENV=./gitlab.env
if test -f "$FILE_ENV"; then
    echo_green "$FILE_ENV file found, loading vars."
    export $(egrep -v '^#' $FILE_ENV | xargs)
fi

### Docker Login on Gitlab Registry
echo_green "Docker Login on $CI_REGISTRY"
docker login -u $CI_REGISTRY_USER -p $CI_JOB_TOKEN $CI_REGISTRY
