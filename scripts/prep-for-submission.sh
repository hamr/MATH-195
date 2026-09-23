#!/bin/bash

set -eu -o pipefail

PROJ_DIR="$(git rev-parse --show-toplevel)"

function usage {
    cat <<EOF
prep-for-submission.sh SUBDIR
EOF
}

function git_repo_is_dirty {
    # To include untracked files at cost of performance:
    # git status --porcelain
    if git diff --quiet HEAD; then
        return 1
    fi
    return 0
}

if [ $# -lt 1 ]; then
    usage
    exit 0
fi

SUBDIR="$1"
# remove any trailing slashes
SUBDIR="${SUBDIR%%/}"
shift 1

if [ ! -d "${PROJ_DIR}/${SUBDIR}" ]; then
    echo "Not found: directory ${PROJ_DIR}/${SUBDIR}"
    exit 1
fi

if git_repo_is_dirty; then
    echo "Exiting because git repo has uncommitted changes."
    exit 0
fi

GIT_SHORT_HASH="$(git rev-parse --short HEAD)"
TARGET_NAME="${SUBDIR}/${SUBDIR}-homework.pdf"
SUBMIT_NAME="MATH-195-RHamrick-module${SUBDIR}-homework-${GIT_SHORT_HASH}.pdf"

DEST="${PROJ_DIR}/submissions/${SUBMIT_NAME}"

if [ ! -d "${PROJ_DIR}/submissions" ]; then
    mkdir -v "${PROJ_DIR}/submissions"
fi

if [ -f "$DEST" ]; then
    echo "Already exists: $DEST"
    exit
fi

make -C "$PROJ_DIR" "$TARGET_NAME"
cp -a -v "$TARGET_NAME" "$DEST"
