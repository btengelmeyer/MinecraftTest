# Minecraft Dual Server (Java + Bedrock) with Playit + Web Panel

- Java: PaperMC (mods/plugins), Bedrock: Official dedicated server
- Public access via Playit tunnels (no port-forward needed)
- Start/stop each server independently
- Web panel (Bootstrap) to send commands, start/stop, backup-now
- .NET 8 API; scheduled + manual backups

## Quick start (Windows)

1) Java 21:
```
winget install --id EclipseAdoptium.Temurin.21.JDK -e
```

2) Playit:
```
powershell -ExecutionPolicy Bypass -File .\\servers\\tunnel\\start-playit.ps1
```
- Create two tunnels in Playit UI:
  - Java: TCP → 127.0.0.1:25565
  - Bedrock: UDP → 127.0.0.1:19132

3) Start servers:
```
powershell -ExecutionPolicy Bypass -File .\\servers\\java\\start-java.ps1
powershell -ExecutionPolicy Bypass -File .\\servers\\bedrock\\start-bedrock.ps1
```

4) Web API + Panel:
- Terminal in `web/api`:
```
dotnet restore
dotnet run
```
- Open `web/site/index.html` in your browser (defaults to http://localhost:5142)

5) Stop servers:
```
powershell -ExecutionPolicy Bypass -File .\\servers\\java\\stop-java.ps1 -RconPassword changeme
powershell -ExecutionPolicy Bypass -File .\\servers\\bedrock\\stop-bedrock.ps1
```

See `docs/` for full plan, setup and operations.


