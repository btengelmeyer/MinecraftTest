$ErrorActionPreference = "SilentlyContinue"

function Test-Cmd($cmd) {
  $old = $ErrorActionPreference; $ErrorActionPreference="SilentlyContinue"
  $r = (Get-Command $cmd -ErrorAction SilentlyContinue) -ne $null
  $ErrorActionPreference=$old
  return $r
}

function Print($name, $ok, $hint="") {
  if ($ok) { Write-Host ("[OK]  " + $name) -ForegroundColor Green }
  else {
    Write-Host ("[MISS] " + $name) -ForegroundColor Yellow
    if ($hint -ne "") { Write-Host ("       " + $hint) -ForegroundColor DarkGray }
  }
}

$root   = Split-Path -Parent $PSScriptRoot
$javaDir= Join-Path $root "servers\java"
$bedDir = Join-Path $root "servers\bedrock"
$tunDir = Join-Path $root "servers\tunnel"
$tools  = Join-Path $root "tools"

Write-Host "Bootstrap diagnostics" -ForegroundColor Cyan

$hasDotnet = Test-Cmd "dotnet"
$hasJava   = Test-Cmd "java"
$hasPwsh   = $true
$hasSch    = Test-Cmd "schtasks"

Print ".NET SDK (dotnet)" $hasDotnet "Install: winget install Microsoft.DotNet.SDK.8"
Print "Java 21 (java)"     $hasJava   "Install: winget install EclipseAdoptium.Temurin.21.JDK -e"
Print "PowerShell"         $hasPwsh
Print "Task Scheduler"     $hasSch    "Built-in on Windows"

$paths = @(
  @{ n="servers\java"; p=$javaDir },
  @{ n="servers\bedrock"; p=$bedDir },
  @{ n="servers\tunnel"; p=$tunDir },
  @{ n="web\api"; p=(Join-Path $root "web\api") },
  @{ n="web\site"; p=(Join-Path $root "web\site") },
  @{ n="tools"; p=$tools }
)
foreach ($x in $paths) {
  $exists = Test-Path $x.p
  Print $x.n $exists
}

function Test-Rule($name){ (netsh advfirewall firewall show rule name="$name" | Out-String) -match "Rule Name:" }
$fwJava   = Test-Rule "Minecraft 25565"
$fwBedUdp = Test-Rule "Bedrock UDP 19132"
$fwPhant  = Test-Rule "Phantom UDP 19132"

Print "Firewall: TCP 25565 (Java)" $fwJava   'Add: netsh advfirewall firewall add rule name="Minecraft 25565" dir=in action=allow protocol=TCP localport=25565'
Print "Firewall: UDP 19132 (Bedrock)" $fwBedUdp 'Add: netsh advfirewall firewall add rule name="Bedrock UDP 19132" dir=in action=allow protocol=UDP localport=19132'
Print "Firewall: UDP 19132 (Phantom)" $fwPhant  'Add: netsh advfirewall firewall add rule name="Phantom UDP 19132" dir=in action=allow protocol=UDP localport=19132'

$mcrcon = Join-Path $tools "mcrcon.exe"
$phant  = Join-Path $tools "phantom.exe"
Print "mcrcon.exe (for safe saves/backups)" (Test-Path $mcrcon) 'Get via scripts/register-backup-task.ps1 or manual from GitHub Tiiffi/mcrcon'
Print "phantom.exe (Xbox LAN proxy)" (Test-Path $phant) 'Get via scripts/start-xbox-proxy.ps1 or manual from GitHub jhead/phantom'

$javaProps = Join-Path $javaDir "server.properties"
$bedProps  = Join-Path $bedDir "server.properties"
$apiCfg    = Join-Path $root "web\api\appsettings.json"
Print "servers\\java\\server.properties" (Test-Path $javaProps) "Ensure enable-rcon=true and set rcon.password"
Print "servers\\bedrock\\server.properties" (Test-Path $bedProps) "Ensure enable-rcon=true and set rcon.password"
Print "web\\api\\appsettings.json" (Test-Path $apiCfg) "Mirror RCON passwords and script paths"

Write-Host "" 
Write-Host "Next:" -ForegroundColor Cyan
Write-Host "- Run scripts/register-backup-task.ps1 to schedule nightly backups."
Write-Host "- Use scripts/publish-api.ps1 to build a single-file API into dist\\api."
Write-Host "- Start Playit and create tunnels (TCP 25565, UDP 19132)."
Write-Host "- Start Phantom for Xbox LAN join if needed." 


