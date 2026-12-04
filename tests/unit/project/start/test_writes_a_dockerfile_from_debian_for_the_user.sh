#!/bin/bash
#
# start writes a Dockerfile from Debian with FFmpeg and pip, whose image runs
# as a user of your name, UID and GID.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../helpers/stand_ins.sh"
stand_ins

project start > /dev/null 2>&1 || fail "start failed"
dockerfile=$WORK/run/Dockerfile

grep -q "^FROM debian:" "$dockerfile" || fail "not from Debian"
grep -qw ffmpeg "$dockerfile" || fail "no FFmpeg"
grep -qw python3-pip "$dockerfile" || fail "no pip"
grep -qx "RUN useradd -u $(id -u) -g $(id -g) --create-home -r $USER" "$dockerfile" || fail "no user of your UID and GID"
grep -qx "USER $USER" "$dockerfile" || fail "the image does not run as $USER"
echo PASS
