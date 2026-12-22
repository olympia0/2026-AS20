# MD5 Hashcat Exercise

## Description

An Applied Script course exercise demonstrating
the limitations of MD5 password hashing and
precomputed lookup tables.

## Requirements

- Kali Linux
- Python 3
- Bash
- Hashcat
- OpenCL

## Password Policy

- 9 numeric digits (0-9)
- 10 randomly generated test passwords
- Cryptographic randomness using Python secrets
- MD5 hashes for educational purposes only

## Rainbow Table Experiment

| Digits | Combinations | Result |
|--------|--------------|--------|
| 3 | 1,000 | Found |
| 4 | 10,000 | Found |
| 5 | 100,000 | Found |
| 6-7 | 1-10 million | Not verified |
| 8 | 100,000,000 | Found |
| 9 | 1,000,000,000 | Not found |
| 10 | 10,000,000,000 | Not found |

The observed boundary in this experiment was
between 8 and 9 digits. This does not establish
a universal security threshold.

## Usage

Generate synthetic test hashes:

```bash
python3 safe-hash.py > my_passwords.txt
```

Run the local lab test:

```bash
chmod +x crack-hash.sh
./crack-hash.sh
```

## Testing Status

- Python script: Passed
- Hash file validation: Passed
- Hashcat installation: Verified
- Hashcat recovery test: Pending

The recovery test was interrupted due to
insufficient allocatable memory in VirtualBox.
The virtual machine currently has 2 GB RAM.

## Security Notice

MD5 is used strictly for educational purposes.
Only synthetic test hashes are used in this lab.

## Partner Challenge

Pending.
