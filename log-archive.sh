#!/usr/bin/env bash

set -euo pipefail

if [[ "${TRACE:-0}" -eq 1 ]]
then
    set -x
fi

# Print help message
help_message() {
    echo "Usage: $0 DIRECTORY..."
    printf "\n%s\n\n" "Log archive tool for log directories in '/var/log'"
    echo "Options:"
    echo "  -h, --help     Show this help message and exit"
}

if [[ "${1:-}" =~ ^-*h(elp)?$ ]]
then
    help_message
    exit 0
fi

readonly BASEDIR="/var/log"
readonly ARCHIVEDIR="$HOME/Archives"

readonly STRIP="$(printf '%*s' 80 '')"

archive() {
    echo "Log directories:"
    echo "${STRIP// /-}"
    printf "%s/%s\n" "$BASEDIR" "$@"

    printf "\n%s\n" "Archiving to $ARCHIVEDIR"
    echo "${STRIP// /-}"

    local archive_file="$ARCHIVEDIR/log_archive_$(date "+%Y%m%d_%H%M%S").tar.gz"
    tar -cvzf "$archive_file" -C "$BASEDIR" "$@"

    printf "\n%s\n" "Archiving complete."
    exit 0
}

main() {
    if [[ $# -eq 0 ]]; then
        printf "%s\n\n" "Error: No log directories specified"
        help_message
        exit 1
    fi

    if [[ ! -r "$BASEDIR" ]]; then
        echo "$BASEDIR: You need root permission to read this directory"
        exit 1
    fi

    mkdir -p "$ARCHIVEDIR"

    for dir in "$@"
    do
        if [[ ! -d "$BASEDIR/$dir" ]]
        then
            echo "Directory '$dir' does not exist in '$BASEDIR'"
            exit 1
        fi
    done

    archive "$@"
}

main "$@"