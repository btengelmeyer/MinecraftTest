$ErrorActionPreference = "Stop"
Set-Location -Path $PSScriptRoot
if (!(Test-Path ".\bedrock_server.exe")) {
  if (!(Test-Path ".\downloads")) { New-Item -ItemType Directory -Path ".\downloads" | Out-Null }
  $zip = ".\downloads\bedrock-server.zip"
  Invoke-WebRequest "https://www.minecraft.net/en-us/download/server/bedrock" -OutFile $zip -UseBasicParsing
  Expand-Archive -Path $zip -DestinationPath $PSScriptRoot -Force
}
if (!(Test-Path ".\server.properties")) { New-Item server.properties -ItemType File | Out-Null }
Start-Process -FilePath ".\bedrock_server.exe" -WorkingDirectory $PSScriptRoot -NoNewWindow
Write-Host "Bedrock server starting..."


