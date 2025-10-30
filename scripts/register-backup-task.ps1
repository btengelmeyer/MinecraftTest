$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$script = Join-Path $PSScriptRoot "backup.ps1"
$taskName = "Minecraft_Backup"
$time = "03:00"

# Create tools folder + download mcrcon for clean saves (optional but recommended)
$tools = Join-Path $root "tools"
if (!(Test-Path $tools)) { New-Item -ItemType Directory -Path $tools | Out-Null }
$mcrcon = Join-Path $tools "mcrcon.exe"
if (!(Test-Path $mcrcon)) {
  Invoke-WebRequest "https://github.com/Tiiffi/mcrcon/releases/latest/download/mcrcon-win-x64.zip" -OutFile (Join-Path $tools "mcrcon.zip")
  Expand-Archive -Path (Join-Path $tools "mcrcon.zip") -DestinationPath $tools -Force
  $found = Get-ChildItem $tools -Recurse -Filter mcrcon.exe | Select-Object -First 1
  if ($found) { Copy-Item $found.FullName $mcrcon -Force }
}

# Create scheduled task (Daily at 03:00, runs as current user)
$action = "powershell -ExecutionPolicy Bypass -File `"$script`" -KeepDays 7"
schtasks /Create /TN $taskName /TR $action /SC DAILY /ST $time /F | Out-Null
Write-Host "Scheduled task '$taskName' created to run daily at $time."


