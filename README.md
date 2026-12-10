# Encrypted Backup and Verified Recovery

A Windows systems-administration project demonstrating encrypted file backup, controlled recovery, and integrity auditing on removable storage. Project period: November 30–December 10, 2026. November 30 covered source inventory, recovery planning and preliminary storage identification; December 1 covered SSD provisioning, VeraCrypt container setup, backup and sample restoration; December 10 covered full recovery and repeatability testing. AI-assisted PowerShell procedures were executed on a physical Windows workstation by the project owner.

**Technologies and practices demonstrated (AI-assisted):** VeraCrypt 1.26.31, PowerShell 7, AES-XTS, SHA-256 manifest auditing, GPT/NTFS, Windows ACL verification, controlled recovery, integrity testing and technical documentation.

## Results

| Measure | Result |
|---|---:|
| Encrypted container | 1 GiB, AES-XTS |
| Backup sets | 2 |
| Selected backup file entries | 50 (241,736 logical bytes) |
| Historical sample restore | 6/50 entries |
| Full restore, December 10 | 50/50 entries; zero hash mismatches |
| Post-reconnection audit | 50/50 entries; both manifests matched |
| Synthetic integrity controls | 2/2 passed |

The 50 entries span two sets; overlapping source files are counted separately. This is selected file-level recovery, not disk imaging or a full-system backup.

![Backup and recovery architecture](assets/architecture.svg)

## Engineering workflow

1. Identified and provisioned a dedicated external USB SSD (GPT/NTFS), verified the VeraCrypt installer signature, and created a fixed-size AES-XTS container. Preserved a separate volume-header backup; header restoration was not tested.
2. Created two allowlisted backup sets and SHA-256 manifests; checked source and destination content. Excluded offline/recall and other out-of-scope files.
3. Reopened the existing container read-only and compared both manifests to recorded historical fingerprints. Audited all 50 payload entries, resolving a manifest-status schema mismatch without rewriting the data.
4. Created an isolated nonsynced restore directory, inspected NTFS ownership/inheritance, restored only included entries using create-new semantics, and checked all restored hashes, sizes, counts and source fingerprints again.
5. Safely dismounted/ejected, reconnected and remounted read-only, then repeated the payload audit. Ran positive and negative integrity controls using a disposable same-length synthetic file.

## Selected evidence

![Read-only volume properties (cropped original photograph)](assets/read-only-properties.png)

*Read-only mounting and zero bytes written at the Phase 1 observation; final mount counters and ejection were owner-confirmed.*

![Complete recovery execution (cropped original screenshot)](assets/full-recovery.png)

![Reconnection audit and controlled mismatch (cropped original screenshot)](assets/integrity-controls.png)

The screenshots are selected crops of owner-executed results, not simulations. The private evidence register preserves original references; no raw backup contents or private manifests are published.

## Reusable material

- [Recovery runbook](docs/recovery-runbook.md)
- [Validation and limitations](docs/validation.md)
- [PowerShell examples and provenance](scripts/README.md)

## Boundaries

Only the container is encrypted, not the entire SSD. Both backup sets share one physical device. The isolated restore was file-content recovery, not a recreation of original permissions, applications or boot state. No media endurance, offsite recovery, header restore, scheduled backup or bare-metal recovery was tested. Disk health is Windows-reported, not a comprehensive diagnostic. The related endpoint recovery and future Clonezilla imaging lab address different layers of recovery.
