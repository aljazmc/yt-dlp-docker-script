#!/bin/bash
#
# clean keeps cookies.txt, command.sh and every file of the repository,
# CONTRIBUTING.md too.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../helpers/stand_ins.sh"
stand_ins

cd "$WORK/run" || exit 1
touch .gitignore CONTRIBUTING.md LICENSE README.md cookies.txt command.sh
mkdir -p .github/workflows tests
touch .github/workflows/ci.yml tests/run.sh
project clean > /dev/null 2>&1 || fail "clean failed"

for file in .gitignore CONTRIBUTING.md LICENSE README.md cookies.txt command.sh project.sh .github tests; do
    [ -e "$file" ] || fail "clean removed $file"
done
echo PASS
