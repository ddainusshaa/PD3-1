$logPath = "$env:USERPROFILE\Documents\Apkope.log"
$drive = Get-PSDrive C
$freePercent = ($drive.Free / $drive.Used) * 100
$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

if ($freePercent -lt 25) {
    $before = (Get-ChildItem $env:TEMP -Recurse -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
    $before += (New-Object -ComObject Shell.Application).NameSpace(0x0a).Items() | Measure-Object -Property Size -Sum | Select-Object -ExpandProperty Sum
    
    Remove-Item -Path "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue
    Clear-RecycleBin -Confirm:$false -ErrorAction SilentlyContinue
    
    $after = (Get-ChildItem $env:TEMP -Recurse -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
    $releasedGB = [math]::Round(($before - $after) / 1GB, 2)
    
    "[$timestamp] Tirisana veikta. Atbrivoti $releasedGB GB." | Out-File -FilePath $logPath -Append
} else {
    "[$timestamp] Vieta pietiekama." | Out-File -FilePath $logPath -Append
}