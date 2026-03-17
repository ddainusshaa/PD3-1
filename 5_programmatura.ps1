$output = winget upgrade

$header = $output | Select-String -Pattern "^Name\s+Id\s+Version\s+Available\s+Source"
if (-not $header) {
    Write-Host "Nevar atrast atjauninajumu sarakstu."
    return
}

$startIndex = [int]$header.LineNumber
$dataLines = $output[$startIndex+1..$output.Length] | Where-Object { $_ -match "\S" -and $_ -notmatch "upgrades? available|-{5,}" }

$upgradableCount = $dataLines.Count

Write-Host "Sistema ir $upgradableCount programmas, kuras nepieciesams atjauninat."   