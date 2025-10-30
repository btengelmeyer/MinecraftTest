$ErrorActionPreference = "Stop"
Set-Location -Path $PSScriptRoot
if (!(Test-Path ".\server.jar")) { .\update-paper.ps1 }
@("plugins","backups","logs") | ForEach-Object { if (!(Test-Path $_)) { New-Item -ItemType Directory -Path $_ | Out-Null } }
if (!(Test-Path ".\eula.txt")) { Set-Content -Path ".\eula.txt" -Value "eula=true" -NoNewline }
if (!(Test-Path ".\server.properties")) { New-Item server.properties -ItemType File | Out-Null }
$Xms = "2G"; $Xmx = "4G"
$flags = @(
  "-Xms$Xms","-Xmx$Xmx","-XX:+UseG1GC","-XX:+ParallelRefProcEnabled","-XX:MaxGCPauseMillis=100",
  "-XX:+UnlockExperimentalVMOptions","-XX:+DisableExplicitGC","-XX:G1NewSizePercent=20","-XX:G1ReservePercent=20",
  "-XX:MaxTenuringThreshold=1","-XX:G1HeapRegionSize=16m","-XX:+AlwaysPreTouch",
  "-Dusing.aikars.flags=https://mcflags.emc.gs","-Daikars.new.flags=true"
)
Start-Process -FilePath "java" -ArgumentList ($flags + @("-jar","server.jar","--nogui")) -WorkingDirectory $PSScriptRoot -NoNewWindow
Write-Host "Java server starting..."


