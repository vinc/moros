#!/bin/sh

set -e

if [ $# -lt 1 ]; then
  echo "Usage: $0 <dest> [rsync options...]" >&2
  exit 1
fi

dest="$1"
shift

cd "$(dirname "$0")"

rsync -av --copy-links \
  --exclude='.*' \
  --exclude=build.sh \
  --exclude=deploy.sh \
  "$@" \
  ./ "$dest"
