# Script: Windows Defender Telemetry
# Author: Olympia
# Course: Applied Script

$events = Get-WinEvent -FilterHashtable @{
    LogName = 'Microsoft-Windows-Windows Defender/Operational'
    Id      = 1116, 1117
} -MaxEvents 4 -ErrorAction SilentlyContinue

Write-Host "=== Windows Defender Telemetry ===" -ForegroundColor Cyan

if ($events) {
    $events | Format-List TimeCreated, Id, Message
}
else {
    Write-Host "No matching events found." -ForegroundColor Yellow
}

