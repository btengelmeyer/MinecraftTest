$ErrorActionPreference = "Stop"
Set-Location -Path (Join-Path $PSScriptRoot "..\web\api")
dotnet restore
dotnet publish /p:PublishProfile=FolderProfile
Write-Host "API published to dist\\api"


