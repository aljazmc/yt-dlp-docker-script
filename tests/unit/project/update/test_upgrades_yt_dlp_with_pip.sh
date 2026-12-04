#!/bin/bash
#
# update upgrades yt-dlp with pip in the container, and does nothing else.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../helpers/stand_ins.sh"
stand_ins

project update > /dev/null 2>&1 || fail "update failed"

[ "$(cat "$WORK/calls")" = "docker compose run --rm yt-dlp pip3 install --break-system-packages --user -U yt-dlp" ] \
    || fail "the calls were: $(cat "$WORK/calls")"
echo PASS
