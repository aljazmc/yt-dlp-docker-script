#!/bin/bash
#
# On GNU/Linux the compose service runs as your UID and GID, so the downloads
# belong to you, and start says it added that line.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../helpers/stand_ins.sh"
stand_ins

output=$(OSTYPE=linux-gnu project start 2>&1) || fail "start failed: $output"

grep -q "^        user: $(id -u):$(id -g)$" "$WORK/run/docker-compose.yml" || fail "no user line"
[[ "$output" == *"Adding user configuration line"* ]] || fail "it did not say so: $output"
echo PASS
