#!/usr/bin/env bash
# Automated Log File Cleanup
# Lists .log files older than 7 days. Add --delete to actually remove them.
# Usage:
#   ./cleanup_logs.sh /path/to/log-directory        (preview only)
#   ./cleanup_logs.sh /path/to/log-directory --delete

set -uo pipefail

RETENTION_DAYS=7
TARGET_DIR="${1:-}"
MODE="${2:-}"

# Check that a target directory was supplied.
if [[ -z "$TARGET_DIR" ]]; then
    echo "Error: Please provide a directory to scan."
    echo "Usage: $0 /path/to/log-directory [--delete]"
    exit 1
fi

# Check that the target exists and is a directory.
if [[ ! -d "$TARGET_DIR" ]]; then
    echo "Error: '$TARGET_DIR' does not exist or is not a directory."
    exit 1
fi

# Accept only the preview mode (default) or the explicit --delete option.
if [[ -n "$MODE" && "$MODE" != "--delete" ]]; then
    echo "Error: Unknown option '$MODE'. Use --delete to remove old files."
    exit 1
fi

echo "Scanning directory: $TARGET_DIR"
echo "Finding .log files older than $RETENTION_DAYS days..."

found=0
failed=0

# -type f limits matches to files; -name '*.log' selects log files.
# -mtime +7 selects files whose last modification was more than 7 days ago.
while IFS= read -r -d '' file; do
    found=1

    if [[ "$MODE" == "--delete" ]]; then
        # Delete only after the user explicitly supplies --delete.
        if rm -- "$file"; then
            echo "Deleted: $file"
        else
            echo "Error: Could not delete '$file'." >&2
            failed=1
        fi
    else
        # Preview mode does not change or delete any files.
        echo "Would delete: $file"
    fi
done < <(find "$TARGET_DIR" -type f -name '*.log' -mtime +"$RETENTION_DAYS" -print0 2>/dev/null)

# Report when no matching files were found.
if [[ "$found" -eq 0 ]]; then
    echo "No .log files older than $RETENTION_DAYS days were found."
fi

if [[ "$failed" -ne 0 ]]; then
    echo "Finished with errors. Check file permissions and try again." >&2
    exit 1
fi

if [[ "$MODE" == "--delete" ]]; then
    echo "Cleanup completed."
else
    echo "Preview completed. No files were deleted."
    echo "To delete the listed files, run again with --delete."
fi
