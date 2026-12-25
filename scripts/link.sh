#!/usr/bin/env bash
set -e

if [[ $# -ne 2 ]]; then
    echo "Usage: $0 SOURCE DESTINATION" >&2
    exit 1
fi

source=$(realpath -e "$1")
destination="$2"

if [[ "$destination" -ef "$source" ]]; then
    exit 0
fi

mkdir -p "$(dirname "$destination")"

if [[ -e "$destination" || -L "$destination" ]]; then
    backup=$(mktemp -d "$destination.backup.XXXXXXXX")
    mv -v "$destination" "$backup/"
fi

ln -svT "$source" "$destination"
