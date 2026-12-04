#!/bin/bash
#
# On another system, such as macOS, where Docker maps the files itself, the
# compose file has no user line.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../helpers/stand_ins.sh"
stand_ins

OSTYPE=darwin24 project start > /dev/null 2>&1 || fail "start failed"

grep -q "user:" "$WORK/run/docker-compose.yml" && fail "a user line on macOS"
echo PASS
