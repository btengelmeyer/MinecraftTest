param(
  [string]$Target = "127.0.0.1:19132"
)

$ErrorActionPreference = "Stop"
$root   = Split-Path -Parent $PSScriptRoot
$tools  = Join-Path $root "tools"
$exe    = Join-Path $tools "phantom.exe"

if (!(Test-Path $tools)) { New-Item -ItemType Directory -Path $tools | Out-Null }
if (!(Test-Path $exe)) {
  $zip = Join-Path $tools "phantom.zip"
  Invoke-WebRequest "https://github.com/jhead/phantom/releases/latest/download/phantom-windows.zip" -OutFile $zip
  Expand-Archive -Path $zip -DestinationPath $tools -Force
  $found = Get-ChildItem $tools -Recurse -Filter phantom.exe | Select-Object -First 1
  if ($found) { Copy-Item $found.FullName $exe -Force }
}

try {
  netsh advfirewall firewall add rule name="Phantom UDP 19132" dir=in action=allow protocol=UDP localport=19132 | Out-Null
} catch {}

Write-Host "Starting Phantom to advertise $Target as a LAN game for consoles..."
Start-Process -FilePath $exe -ArgumentList @("-server",$Target) -WorkingDirectory $tools -NoNewWindow


