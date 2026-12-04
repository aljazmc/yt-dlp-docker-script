#!/bin/bash
#
# A word that is not one of its commands gets the usage and exit code 1;
# project.sh never runs it, be it a function, a variable or a program like ls.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../helpers/stand_ins.sh"
stand_ins

touch "$WORK/run/download.mp4"
output=$(project ls 2>&1)
status=$?

[ "$status" -eq 1 ] || fail "exit code $status, not 1"
[ "$output" = "Usage: ./project.sh {start|update|clean}" ] || fail "it ran ls: $output"
echo PASS
