$ErrorActionPreference = "Stop"
$Project    = "paper"
$VersionObj = Invoke-RestMethod "https://api.papermc.io/v2/projects/$Project"
$LatestMaj  = ($VersionObj.versions | Sort-Object {[version]($_ -replace '[^\d\.]','')} -Descending | Select-Object -First 1)
$BuildsObj  = Invoke-RestMethod "https://api.papermc.io/v2/projects/$Project/versions/$LatestMaj"
$LatestBld  = ($BuildsObj.builds | Sort-Object -Descending | Select-Object -First 1)
$FileName   = "$Project-$LatestMaj-$LatestBld.jar"
$Url        = "https://api.papermc.io/v2/projects/$Project/versions/$LatestMaj/builds/$LatestBld/downloads/$FileName"
Invoke-WebRequest $Url -OutFile ".\server.jar"
Write-Host "Downloaded $FileName -> server.jar"


