Write-Host "NOMAD DRIVE CLOUD PC SETUP"

# Check Windows
$os = Get-CimInstance Win32_OperatingSystem
Write-Host "Operating System: $($os.Caption)"

# Check GPU
$gpu = Get-CimInstance Win32_VideoController
$gpu | Select-Object Name

# Check RAM
$ram = Get-CimInstance Win32_ComputerSystem
Write-Host "RAM: $([math]::Round($ram.TotalPhysicalMemory / 1GB)) GB"

Write-Host "Setup check completed!"
