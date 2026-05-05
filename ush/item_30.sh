#!/bin/bash

# Target directory to scan, defaults to the current directory
TARGET_DIR="${1:-.}"

echo "Scanning for 'set -x' in shell scripts..."
echo "Target: $TARGET_DIR"
echo "----------------------------------------"

# Find all files ending in .sh
# (If your scripts lack the .sh extension, you will need to adjust this find command)
find "$TARGET_DIR" -type f -name "*.sh" | while read -r script_file; do
    
    # Use grep to look for the pattern:
    # ^[[:space:]]* = Ignores leading spaces/indentation (prevents matching comments)
    # set[[:space:]]+ = The word 'set' followed by at least one space
    # -[a-zA-Z]*x     = Matches '-x', '-ex', '-eux', etc.
    
    if grep -qE '^[[:space:]]*set[[:space:]]+-[a-zA-Z]*x' "$script_file"; then
        echo "[PASS] $script_file"
    else
        echo "[FAIL] $script_file - Missing 'set -x'"
    fi
    
done

echo "----------------------------------------"
echo "Scan complete."
