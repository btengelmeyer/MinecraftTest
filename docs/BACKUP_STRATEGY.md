# Backup Strategy

## Nightly
- Scheduled task via scripts/register-backup-task.ps1 @ 03:00 local.
- Retention: 7 days (edit KeepDays).

## Manual
- Web button → API POST /api/backup/now
- Zips: servers/java/backups/java-*.zip and servers/bedrock/backups/bedrock-*.zip

## Consistency
- Java: save-off + save-all flush over RCON if mcrcon.exe is present.
- Bedrock: save hold/save resume over RCON if enabled.

## Restore
- Stop server.
- Unzip backup over world(s) folder.
- Start server.
