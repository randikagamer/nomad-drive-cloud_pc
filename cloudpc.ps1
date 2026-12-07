
Write-Host "NOMAD DRIVE CLOUD PC"
Write-Host "======================"

Write-Host "`nChecking Windows..."
Get-CimInstance Win32_OperatingSystem |
Select-Object Caption

Write-Host "`nChecking CPU..."
Get-CimInstance Win32_Processor |
Select-Object Name

Write-Host "`nChecking RAM..."
$ram = Get-CimInstance Win32_ComputerSystem
Write-Host "RAM: $([math]::Round($ram.TotalPhysicalMemory / 1GB, 2)) GB"

Write-Host "`nChecking GPU..."
if (Get-Command nvidia-smi -ErrorAction SilentlyContinue) {
    nvidia-smi
} else {
    Write-Host "NVIDIA GPU not detected"
}

Write-Host "`nCheck complete!"
