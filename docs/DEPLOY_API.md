# Deploy API (single-file)

## Build
```
powershell -ExecutionPolicy Bypass -File .\scripts\publish-api.ps1
```
Outputs to `dist\api\`.

## Run
```
dist\api\WebApi.exe
```

## Service (optional)
Use NSSM:
- Path: `dist\api\WebApi.exe`
- Startup dir: project root
Start the service; API runs on http://localhost:5142 (per `appsettings.json`).
