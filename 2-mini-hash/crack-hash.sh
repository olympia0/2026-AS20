#!/bin/bash

# MD5 Hashcat exercise
# For synthetic test hashes only


HASH_FILE="${1:-my_passwords.txt}"
MASK="${2:-?d?d?d?d?d?d?d?d?d}"

if ! command -v hashcat >/dev/null 2>&1; then
    echo "[ERROR] Hashcat is not installed." >&2
    exit 1
fi

if [ ! -r "$HASH_FILE" ]; then
    echo "[ERROR] Hash file is unavailable." >&2
    exit 1
fi

echo "=== MD5 Hashcat Exercise ==="

hashcat -m 0 -a 3 "$HASH_FILE" "$MASK" -O
STATUS=$?

echo "=== Recovered test passwords ==="

hashcat -m 0 "$HASH_FILE" --show

exit "$STATUS"

