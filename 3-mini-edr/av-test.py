# Script: Antivirus and EDR Test
# Author: Olympia
# Course: Applied Script
# Version: 1.0

import platform
import sys
import time
import tempfile
from pathlib import Path


system = platform.system()

if system == "Windows":
    print("[+] Windows detected. Continuing...")

elif system == "Linux":
    print("[ERROR] This script requires Windows.")
    sys.exit(1)

elif system == "Darwin":
    print("[ERROR] macOS detected. This script requires Windows.")
    sys.exit(1)

else:
    print(f"[ERROR] Unsupported operating system: {system}")
    sys.exit(1)

import platform
import sys
import hashlib

# EICAR standard antivirus test signature
eicar_str = r"X5O!P%@AP[4\PZX54(P^)7CC)7}$EICAR-STANDARD-ANTIVIRUS-TEST-FILE!$H+H*"

# Calculate SHA-256 hash
sha256_hash = hashlib.sha256(eicar_str.encode("utf-8")).hexdigest()

print(f"[*] EICAR SHA-256: {sha256_hash}")
print(f"[*] VirusTotal: https://www.virustotal.com/gui/file/{sha256_hash}")

# Create a temporary antivirus test file
with tempfile.TemporaryDirectory(prefix="av-test-") as temp_dir:
    test_file = Path(temp_dir) / "AV-TEST-NOT-DANGEROUS.txt"

    print(f"[*] Test file: {test_file}")

    try:
        test_file.write_bytes(eicar_str.encode("utf-8"))
        print("[+] Test file created.")

    except OSError as error:
        print(f"[WARNING] File creation failed: {error}")

    time.sleep(3)

    try:
        if not test_file.exists():
            print("[!] Test file is no longer available.")

        elif test_file.read_bytes() == eicar_str.encode("utf-8"):
            print("[!] Test signature is still readable.")

        else:
            print("[!] File content has changed.")

    except OSError as error:
        print(f"[WARNING] File could not be read: {error}")


