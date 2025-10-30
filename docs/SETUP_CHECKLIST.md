# Setup Checklist

## Repo
- git init → add all → push to GitHub.

## Dev Laptop (first run)
- Install .NET 8 SDK (for API).
- Java 21 (Temurin) if testing Java server locally.
- PowerShell execution policy: allow running local scripts.

## Host PC (final)
- Java 21 (Temurin).
- .NET 8 SDK (or publish the API and run the exe).
- Windows firewall inbound rules:
  - TCP 25565 (Java)
  - UDP 19132 (Bedrock)
- Playit account: create two tunnels:
  - Java: TCP → 127.0.0.1:25565
  - Bedrock: UDP → 127.0.0.1:19132
- Optional scheduled tasks:
  - Nightly backups (scripts/register-backup-task.ps1).
  - Phantom on login (Xbox LAN proxy).

## Config
- servers/java/server.properties: set rcon.password.
- servers/bedrock/server.properties: set rcon.password.
- web/api/appsettings.json: mirror both passwords + script paths.

## Smoke Test
- Start Java & Bedrock scripts.
- Start Playit.
- From PC: Java join localhost:25565, Bedrock join localhost:19132.
- From friend: join Playit hostname:port (Java and Bedrock).
- Xbox: see LAN server via Phantom; join from Friends tab.
