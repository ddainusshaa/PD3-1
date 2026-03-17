$DefenderStatus = Get-MpComputerStatus
$RealTimeEnabled = $DefenderStatus.RealTimeProtectionEnabled
$QuickScanAge = $DefenderStatus.QuickScanAge

if (-not $RealTimeEnabled -or $QuickScanAge -gt 3) {
    Write-Host "Sistema ir apdraudeta!" -ForegroundColor Red
} else {
    Write-Host "Sistema ir drosa!" -ForegroundColor Green
}