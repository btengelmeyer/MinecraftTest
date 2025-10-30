# Operations

## Start
- Java: powershell -ExecutionPolicy Bypass -File .\servers\java\start-java.ps1
- Bedrock: powershell -ExecutionPolicy Bypass -File .\servers\bedrock\start-bedrock.ps1
- Playit: powershell -ExecutionPolicy Bypass -File .\servers\tunnel\start-playit.ps1
- Web API: dotnet run (in web/api)
- Control UI: open web/site/index.html

## Stop
- Java (clean via RCON): powershell -ExecutionPolicy Bypass -File .\servers\java\stop-java.ps1 -RconPassword <pw>
- Bedrock (current: kill): powershell -ExecutionPolicy Bypass -File .\servers\bedrock\stop-bedrock.ps1

## Backup
- Manual: POST http://localhost:5142/api/backup/now (or button in UI)
- Nightly: run scripts/register-backup-task.ps1 once

## Logs / Worlds
- Java worlds: servers/java/world*, logs in servers/java/logs
- Bedrock worlds: servers/bedrock/worlds, logs in servers/bedrock/logs
- Backups: servers/java/backups, servers/bedrock/backups

## Updates
- Java Paper: run servers/java/update-paper.ps1 (then restart)
- Bedrock: re-download server zip if Mojang updates
- API/UI: pull latest repo, dotnet build/run
