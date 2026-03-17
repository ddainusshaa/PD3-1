$ErrorActionPreference = "SilentlyContinue"

$StartDate = (Get-Date).AddDays(-7)
$LogName = "System"
$EntryType = "Error"

$Errors = Get-WinEvent -LogName $LogName -After $StartDate -ErrorAction SilentlyContinue | Where-Object { $_.LevelDisplayName -eq "Error" }

$FilePath = [System.Environment]::GetFolderPath("MyDocuments") + "\Errors.txt"

$Output = @()

if ($Errors.Count -gt 10) {
    $Output += "[KRITISKI] Daudz kludas!"
}
else {
    $Output += "[OK] Kludu nav."
}

foreach ($ErrorEntry in $Errors) {
    $Time = $ErrorEntry.TimeCreated
    $Message = $ErrorEntry.Message.Trim()
    $Output += "$Time : $Message"
}

$Output | Out-File -FilePath $FilePath -Encoding UTF8

Write-Host "Kludu zurnals saglabats: $FilePath"   