#!/bin/bash

set -eu

declare -r FILENAME=$(date "+%y%m%d_help")
declare -r FILEPATH="/tmp/${FILENAME}.tgz"

(cd "$HOME/.password-store" && tar -czf "$FILEPATH" $(ls .))

echo "$FILEPATH"

