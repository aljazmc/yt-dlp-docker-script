#!/bin/bash
#
# Without a command, project.sh prints its usage and exits with 1.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../helpers/stand_ins.sh"
stand_ins

# shellcheck disable=SC2119 # no command at all, on purpose
output=$(project 2>&1)
status=$?

[ "$status" -eq 1 ] || fail "exit code $status, not 1"
[ "$output" = "Usage: ./project.sh {start|update|clean}" ] || fail "it said: $output"
echo PASS
