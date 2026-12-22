# Exercise 3 – Windows AV/EDR Testing

## Purpose
Test Microsoft Defender's response to the harmless EICAR
antivirus test signature using Python and PowerShell.

## Requirements
- Windows
- Python 3
- PowerShell
- Active Microsoft Defender protection

## Usage

Run the antivirus test:

```powershell
python av-test.py
```

Retrieve Windows Defender telemetry:

```powershell
.\get-telemetry.ps1
```

## Results

Test date: 2026-12-22

| Test | Result |
|---|---|
| Windows detection | Passed |
| SHA-256 generation | Passed |
| EICAR detection | Passed |
| Event ID 1116 | Detected |
| Event ID 1117 | Action taken |
| Threat name | Virus:DOS/EICAR_Test_File |
| Threat ID | 2147519003 |
| Action | Quarantine |
| ActionSuccess | True |
| VirusTotal | 63/66 detections |

## Conclusion

Microsoft Defender successfully detected and quarantined
the EICAR test file. The Python script handled the file
read error without crashing.

PowerShell telemetry confirmed the detection and the
successful security action.

## Evidence

![Test results](dump.png)

The screenshot combines evidence from multiple test runs.
Personal information has been redacted.

## Safety

EICAR is a harmless antivirus test signature intended
for security testing. Microsoft Defender remained enabled
throughout the exercise.