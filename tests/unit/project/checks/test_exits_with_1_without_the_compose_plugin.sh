#!/bin/bash
#
# Without the compose plugin of Docker, project.sh says so and exits with 1,
# before it writes anything.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../helpers/stand_ins.sh"
stand_ins

output=$(NO_COMPOSE=1 project start 2>&1)
status=$?

[ "$status" -eq 1 ] || fail "exit code $status, not 1"
[ "$output" = "Compose plugin is not installed. Exiting..." ] || fail "it said: $output"
[ ! -e "$WORK/run/Dockerfile" ] || fail "it wrote a Dockerfile"
echo PASS
