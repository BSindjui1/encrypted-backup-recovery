# Backup and recovery runbook

## Before any operation
Identify the intended USB device by bus, capacity, nonboot/nonsystem status and volume label, not drive letter alone. Confirm custody, adequate space and permission to use the disk. Never initialize, format or repair an existing backup during verification. Verify the container path and size. Enter credentials privately and keep password caching off. Keep the volume-header backup and password separately protected.

## Create a backup (design procedure)
Mount the authorized container writable only for a separately approved new backup. Select an explicit allowlist of resident regular files. Exclude offline/recall, links, secrets and unapproved paths; record exclusions. For every included source, record relative destination path, bytes, status and SHA-256. Copy only to a new destination, never overwrite. Compare source and copy sizes/hashes and recheck source stability; write the manifest last and keep its fingerprint independently. Stop on change, collision, access failure or mismatch. This describes the historical workflow; no original backup script is supplied.

## Verify and restore
1. Mount the correct existing container read-only, confirm the backing association and verify the manifest fingerprint against the trusted historical record.
2. Parse the manifest using the correct schema/status labels. Check expected included/excluded counts, safe relative paths, uniqueness, no reparse points and all payload sizes/hashes. Do not compare to current working files that may legitimately have changed.
3. Select a new isolated local restore destination outside sync; verify space, ownership and inherited ACLs before payload creation. Keep backup sets separate. Confirm the destination does not overlap source or original working data.
4. Open destination files exclusively with CreateNew. Read sources without writing; verify each recovered size and SHA-256; do not run restored code or load restored settings.
5. Rehash both backup sets and manifests, verify the restored file counts, paths, sizes and hashes and inspect destination permissions. On failure, stop, preserve partial results privately and diagnose before retrying; do not delete or overwrite automatically.
6. Confirm read-only status and zero writes since mount, dismount and safely eject. Retain restored files privately, with local encryption and retention reviewed separately.

## Failure handling
Manifest mismatch: stop and reconcile the trusted baseline. Missing/changed file: stop and retain evidence; do not repair in place. Unexpected manifest labels: inspect header and counts and adapt the parser explicitly. Permission discrepancy: stop; do not change parent ACLs to force success. Screenshot protection: use a photo or owner attestation rather than disable protections. Test mismatch detection only with disposable data outside real backup and recovery roots.
