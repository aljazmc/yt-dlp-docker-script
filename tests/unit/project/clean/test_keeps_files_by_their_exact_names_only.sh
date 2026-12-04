#!/bin/bash
#
# clean keeps files by their exact names: a download whose name merely
# contains one, such as a video about a README.md, goes too.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../helpers/stand_ins.sh"
stand_ins

cd "$WORK/run" || exit 1
touch "How to write a README.md.mp4" "my cookies.txt.part"
project clean > /dev/null 2>&1 || fail "clean failed"

[ ! -e "How to write a README.md.mp4" ] || fail "a download named after README.md was kept"
[ ! -e "my cookies.txt.part" ] || fail "a download named after cookies.txt was kept"
echo PASS
