#!/bin/bash

PATH_ARGUMENT=${1:-.}
SCRIPT_PATH="$( cd "$(dirname "$0")" >/dev/null 2>&1 || exit 1; pwd -P )"
PROJECT_ROOT=$("$SCRIPT_PATH"/absolute_path.sh "$PATH_ARGUMENT")
FVM=''

codeFormat() {
    cd "$PROJECT_ROOT" || exit 1

    EXIT_STATUS=0

    echo "⏳ Code formatting..."
    $FVM dart format . || EXIT_STATUS=$?
    if [ $EXIT_STATUS -ne 0 ]; then
        echo "⛔️ Error: can not format code"
        exit $EXIT_STATUS
    fi
    echo "✅ Code formatted"

    echo Exit status: $EXIT_STATUS
    exit $EXIT_STATUS
}

case $1 in
    --useFvm)
        FVM='fvm'
        codeFormat
        ;;
    *)
        codeFormat
        ;;
esac
