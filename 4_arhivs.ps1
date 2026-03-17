$SourceFile = "C:\Users\A250599DO\Documents\Errors.txt"
$DestinationPath = "."

$Timestamp = Get-Date -Format "yyyy-MM-dd"
$ArchiveName = "Atskaite_$Timestamp.zip"
$ArchivePath = Join-Path $DestinationPath $ArchiveName

Compress-Archive -Path $SourceFile -DestinationPath $ArchivePath -Force

$FileSizeKB = (Get-Item $ArchivePath).Length / 1KB
Write-Host "Arhiva izmers: $([Math]::Round($FileSizeKB, 2)) KB"   