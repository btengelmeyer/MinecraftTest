param(
  [int]$KeepDays = 7
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$javaDir = Join-Path $root "servers\java"
$bedDir  = Join-Path $root "servers\bedrock"
$tools   = Join-Path $root "tools"
$mcrcon  = Join-Path $tools "mcrcon.exe"

function Parse-Props($path) {
  $h=@{}
  if (Test-Path $path) {
    Get-Content $path | ForEach-Object {
      if ($_ -match '^\s*#') { return }
      if ($_ -match '^\s*$') { return }
      $k,$v = $_.Split('=',2)
      if ($k) { $h[$k.Trim()] = ($v ?? "").Trim() }
    }
  }
  return $h
}

function Ensure-Folder($p){ if (!(Test-Path $p)) { New-Item -ItemType Directory -Path $p | Out-Null } }

function Zip-Path($srcPaths, $destZip) {
  if (Test-Path $destZip) { Remove-Item $destZip -Force }
  Compress-Archive -Path $srcPaths -DestinationPath $destZip -Force
}

function Invoke-Rcon($host,$port,$pw,[string[]]$commands) {
  if (!(Test-Path $mcrcon)) { Write-Host "mcrcon.exe not found at $mcrcon; skipping RCON."; return $false }
  $args = @("-H",$host,"-P",$port.ToString(),"-p",$pw) + $commands
  & $mcrcon @args | Out-Null
  return $true
}

# Java backup
$javaProps = Parse-Props (Join-Path $javaDir "server.properties")
$javaBack  = Join-Path $javaDir "backups"
Ensure-Folder $javaBack

$stamp = Get-Date -Format "yyyyMMdd_HHmmss"
$javaZip = Join-Path $javaBack "java-$stamp.zip"

$javaWorlds = @("world","world_nether","world_the_end") | ForEach-Object { Join-Path $javaDir $_ } | Where-Object { Test-Path $_ }

if ($javaWorlds.Count -gt 0) {
  $usedRcon = $false
  if ($javaProps["enable-rcon"] -eq "true") {
    $usedRcon = Invoke-Rcon ($javaProps["rcon.host"] ?? "127.0.0.1") `
      ([int]($javaProps["rcon.port"] ?? "25575")) `
      ($javaProps["rcon.password"] ?? "") `
      @("save-off","save-all flush")
  }
  try {
    Zip-Path $javaWorlds $javaZip
    Write-Host "Java backup created: $javaZip"
  } finally {
    if ($usedRcon) { Invoke-Rcon "127.0.0.1" ([int]($javaProps["rcon.port"] ?? "25575")) ($javaProps["rcon.password"] ?? "") @("save-on") | Out-Null }
  }
} else {
  Write-Host "No Java worlds found; skipping Java zip."
}

# Bedrock backup
$bedProps = Parse-Props (Join-Path $bedDir "server.properties")
$bedBack  = Join-Path $bedDir "backups"
Ensure-Folder $bedBack

$bedWorldsRoot = Join-Path $bedDir "worlds"
$bedZip = Join-Path $bedBack "bedrock-$stamp.zip"

if (Test-Path $bedWorldsRoot) {
  $usedBedRcon = $false
  if ($bedProps["enable-rcon"] -eq "true") {
    $usedBedRcon = Invoke-Rcon ($bedProps["rcon.host"] ?? "127.0.0.1") `
      ([int]($bedProps["rcon.port"] ?? "19134")) `
      ($bedProps["rcon.password"] ?? "") `
      @("save hold")
    if ($usedBedRcon) { Start-Sleep -Seconds 2 }
  }
  try {
    Zip-Path (Join-Path $bedDir "worlds\*") $bedZip
    Write-Host "Bedrock backup created: $bedZip"
  } finally {
    if ($usedBedRcon) { Invoke-Rcon "127.0.0.1" ([int]($bedProps["rcon.port"] ?? "19134")) ($bedProps["rcon.password"] ?? "") @("save resume") | Out-Null }
  }
} else {
  Write-Host "No Bedrock worlds found; skipping Bedrock zip."
}

# Retention
$cut = (Get-Date).AddDays(-$KeepDays)
Get-ChildItem $javaBack -Filter *.zip -ErrorAction SilentlyContinue | Where-Object { $_.LastWriteTime -lt $cut } | Remove-Item -Force -ErrorAction SilentlyContinue
Get-ChildItem $bedBack  -Filter *.zip -ErrorAction SilentlyContinue | Where-Object { $_.LastWriteTime -lt $cut } | Remove-Item -Force -ErrorAction SilentlyContinue


