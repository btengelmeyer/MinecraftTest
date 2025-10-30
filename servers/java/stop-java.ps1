param([string]$RconHost="127.0.0.1",[int]$RconPort=25575,[string]$RconPassword="")
try {
  if ($RconPassword -ne "") {
    $mcrcon = Join-Path $PSScriptRoot "..\..\tools\mcrcon.exe"
    if (Test-Path $mcrcon) { & $mcrcon -H $RconHost -P $RconPort -p $RconPassword "save-all" "stop"; return }
  }
} catch {}
Get-Process -Name "java" -ErrorAction SilentlyContinue | Where-Object { $_.Path -like "*\\servers\\java\\*" } | Stop-Process


