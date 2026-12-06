#!/usr/bin/env bash
# Author: Ayyushi (2601410085)
set -euo pipefail

if (( $# != 1 )); then
    printf 'Usage: ./backup.sh <folder>\n' >&2
    exit 2
fi
if [[ ! -d "$1" ]]; then
    printf 'Error: folder does not exist: %s\n' "$1" >&2
    exit 1
fi
source_dir=$(cd -- "$1" && pwd -P)
backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p -- "$backup_dir"
backup_dir=$(cd -- "$backup_dir" && pwd -P)
if [[ "$source_dir" == / || "$backup_dir" == "$source_dir" || "$backup_dir" == "$source_dir/"* ]]; then
    printf 'Error: backup destination is inside the source folder.\n' >&2
    exit 1
fi
stamp=$(date '+%Y-%m-%d_%H-%M-%S')
archive="$backup_dir/backup_$stamp.tar.gz"
temp=$(mktemp "$backup_dir/.backup.XXXXXX")
trap 'rm -f -- "$temp"' EXIT
if ! tar -czf "$temp" -C "$(dirname -- "$source_dir")" -- "$(basename -- "$source_dir")"; then
    printf '%s FAILED %s\n' "$stamp" "$archive" >> "$backup_dir/backup.log"
    exit 1
fi
if ! ln -- "$temp" "$archive"; then
    printf '%s FAILED target exists or cannot be linked: %s\n' "$stamp" "$archive" >> "$backup_dir/backup.log"
    exit 1
fi
bytes=$(wc -c < "$archive")
printf 'Backup created: %s (%s bytes)\n' "$archive" "$bytes"
printf '%s SUCCESS %s bytes=%s\n' "$stamp" "$archive" "$bytes" >> "$backup_dir/backup.log"
