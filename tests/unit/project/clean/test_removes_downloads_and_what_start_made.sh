#!/bin/bash
#
# clean takes the containers, volumes and image down and removes the
# downloads, the Dockerfile, the compose file and the installed packages.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../helpers/stand_ins.sh"
stand_ins

cd "$WORK/run" || exit 1
touch Dockerfile docker-compose.yml "Talk - Linux.mp4"
mkdir -p .local/bin .cache/pip
touch .local/bin/yt-dlp
project clean > /dev/null 2>&1 || fail "clean failed"

grep -qx "docker compose down -v --rmi all --remove-orphans" "$WORK/calls" || fail "no compose down"
for file in Dockerfile docker-compose.yml "Talk - Linux.mp4" .local .cache; do
    [ ! -e "$file" ] || fail "$file is still there"
done
echo PASS
