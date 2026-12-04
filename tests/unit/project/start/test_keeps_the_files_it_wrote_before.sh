#!/bin/bash
#
# start leaves a Dockerfile and a docker-compose.yml that are already there as
# they are, so changes made to them survive.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../helpers/stand_ins.sh"
stand_ins

echo "# my Dockerfile" > "$WORK/run/Dockerfile"
echo "# my compose file" > "$WORK/run/docker-compose.yml"
project start > /dev/null 2>&1 || fail "start failed"

[ "$(cat "$WORK/run/Dockerfile")" = "# my Dockerfile" ] || fail "the Dockerfile was written again"
[ "$(cat "$WORK/run/docker-compose.yml")" = "# my compose file" ] || fail "docker-compose.yml was written again"
echo PASS
