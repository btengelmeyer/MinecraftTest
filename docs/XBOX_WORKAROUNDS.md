# Xbox Join Workarounds (Bedrock)

## Phantom (LAN proxy) — Recommended
- Start: powershell -File .\scripts\start-xbox-proxy.ps1 -Target "127.0.0.1:19132" (local) or "<playit-host>:<port>"
- Xbox: Minecraft → Play → Friends → join LAN world shown by Phantom.
- Keep Phantom running; schedule on login if desired.

## BedrockConnect (DNS)
- Host BedrockConnect locally (Docker or Python). Set Xbox DNS to the box IP.
- On Xbox: open Featured Server to access a menu → enter your host:port.
- Use when LAN broadcast isn’t visible or you want “type-in” workflow.

## Notes
- Xbox can’t enter IPs natively; you must use one of the above.
- Playit + Phantom works for both remote and same-Wi‑Fi players.
