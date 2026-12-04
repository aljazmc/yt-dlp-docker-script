#!/bin/bash
#
# start installs yt-dlp with pip in the container, as the user, then shows its
# version, and runs nothing else.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../helpers/stand_ins.sh"
stand_ins

project start > /dev/null 2>&1 || fail "start failed"

expected="docker compose run --rm yt-dlp pip3 install --break-system-packages --user yt-dlp
docker compose run --rm yt-dlp python3 .local/bin/yt-dlp --version
docker compose run --rm yt-dlp sh -c printenv"
[ "$(cat "$WORK/calls")" = "$expected" ] || fail "the calls were: $(cat "$WORK/calls")"
echo PASS
