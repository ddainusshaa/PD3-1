$TopProcesses = Get-Process | Where-Object { $_.ProcessName -ne "svchost" } | Sort-Object -Property WorkingSet -Descending | Select-Object -First 5
$TotalRAM = ($TopProcesses | Measure-Object -Property WorkingSet -Sum).Sum / 1MB
Write-Output "Top 5 procesu total RAM: $([math]::Round($TotalRAM, 1)) MB"   