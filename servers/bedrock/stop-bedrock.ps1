$proc = Get-Process -Name "bedrock_server" -ErrorAction SilentlyContinue | Select-Object -First 1
if ($proc) { Stop-Process -Id $proc.Id -Force }


