# shellcheck shell=bash
#
# A temporary folder, $WORK/run, with a copy of project.sh as a clone has, for
# project.sh to work on, and docker stood in for: it records every call in
# $WORK/calls, but "compose version", so nothing is built, pulled or
# downloaded. With NO_COMPOSE=1 it answers that the compose plugin is missing.
#
# source tests/helpers/stand_ins.sh; stand_ins   sets WORK and PATH

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)

stand_ins() {

    WORK=$(mktemp -d) || exit 1
    # shellcheck disable=SC2064 # WORK is fixed now
    trap "rm -rf '$WORK'" EXIT
    mkdir "$WORK/bin" "$WORK/run"
    cp "$REPO/project.sh" "$WORK/run/"
    export WORK

    cat > "$WORK/bin/docker" <<'DOCKER'
#!/bin/sh
if [ "$1 $2" = "compose version" ]; then
    [ -z "$NO_COMPOSE" ]
    exit
fi
echo "docker $*" >> "$WORK/calls"
DOCKER
    chmod +x "$WORK/bin/docker"
    PATH="$WORK/bin:$PATH"

}

# project <argument...>: runs project.sh in $WORK/run, which it works on
project() {

    (cd "$WORK/run" && bash "$REPO/project.sh" "$@")

}

# fail <message>: end the test as failed
fail() {

    echo "FAIL: $*" >&2
    exit 1

}
