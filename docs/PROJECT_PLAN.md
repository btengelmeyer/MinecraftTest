# Project Plan — Dual Minecraft Server (Java + Bedrock) with Playit + Web Panel

## Goals
- Host Java (Paper) and Bedrock servers locally.
- Public access via Playit tunnels (no router control).
- Start/stop each server independently.
- Mods/plugins on Java; addons on Bedrock.
- Simple web panel for start/stop and commands.
- Nightly backups + on-demand backups.
- Xbox join via LAN proxy (Phantom) or DNS (BedrockConnect).

## Scope (Phase 1)
- Scripts: start/stop Java, start/stop Bedrock, start Playit, backups (scheduled + manual), Xbox proxy.
- Minimal web API (C# .NET 8) and Bootstrap UI.
- GitHub repo with docs, no binaries.

## Deliverables
- servers/java, servers/bedrock, servers/tunnel, scripts/, web/api, web/site, docs/.
- README with Quick Start.
- Task Scheduler scripts for backup and optional proxy.

## Acceptance Criteria
- Start/stop Java/Bedrock via PowerShell scripts and via web panel.
- Execute commands via web panel using RCON.
- Playit exposes Java TCP 25565 and Bedrock UDP 19132.
- Backups zip worlds nightly and on-demand, with retention.
- Xbox joins via LAN proxy (Phantom) from Friends tab.

## Risks
- RCON mismatches (ensure passwords mirrored).
- AV/Firewall blocking PowerShell/process spawn.
- Bedrock server download URL changes.
- Xbox LAN broadcast blocked on some networks (fall back to BedrockConnect DNS).
