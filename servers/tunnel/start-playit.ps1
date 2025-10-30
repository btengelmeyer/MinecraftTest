$ErrorActionPreference = "Stop"
Set-Location -Path $PSScriptRoot
$exe = ".\playit.exe"
if (!(Test-Path $exe)) {
  Invoke-WebRequest "https://playit.gg/download/windows" -OutFile $exe
}
Start-Process -FilePath $exe -ArgumentList "" -WorkingDirectory $PSScriptRoot -NoNewWindow
Write-Host "Playit started. Configure two tunnels: TCP 25565 (Java) and UDP 19132 (Bedrock)."


