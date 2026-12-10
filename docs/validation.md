# Validation and limitations

| Stage | Method | Observed result |
|---|---|---|
| Dec 1 initial backup | source/destination sizes and SHA-256 | 39 entries / 230,388 B |
| Dec 1 supplemental backup | same, with permission troubleshooting | 11 entries / 11,348 B; initial set reverified |
| Dec 1 sample restores | isolated recovery and comparison | 3 entries per set, 19,762 B total |
| Dec 10 integrity audit | independent historical manifest fingerprints, included file sizes and hashes | both manifests matched; 50/50 entries |
| Dec 10 full restore | new isolated root, per-file create-new and ACL checks, final rehash | 39 + 11 entries; 241,736 B; zero mismatch; no overwrite |
| Dec 10 reconnection | physical ejection/reconnection owner-reported, disk checks, remount, both manifests and payload audit | all 50 entries passed |
| Dec 10 positive control | original synthetic 13-byte file | accepted |
| Dec 10 negative control | one character changed; same 13-byte size | HASH_MISMATCH; correctly rejected |

## Troubleshooting and decisions
The original backup encountered execution-context access issues; a bounded owner-executed fallback was used. A supplemental recovery hit an overstrict parent ACL guard; actual inherited child access was checked without changing the ACL. During the later audit the original set used `verified` while the supplemental manifest used `INCLUDE`; the guard stopped before supplemental payload processing. The corrected targeted parser then verified all 11 entries. VeraCrypt screen capture protection was left intact; a photograph provided evidence instead.

## Evidence quality
The December 10 results are supported by owner-executed terminal screenshots and a photograph, not independent workstation execution by the documenting agent. Safe eject and final zero-write confirmations are owner attestations. Earlier results are documented historical records. The isolated destination was outside known sync directories, owner-confirmed to the best of their knowledge; internal-disk encryption was not verified. No elapsed-time benchmark was measured. SHA-256 verifies content against a trusted baseline, not authenticity if both payload and reference are compromised. Scope excludes nonincluded files (2 and 8 manifest exclusions, respectively), full operating-system and application recovery, header recovery, offsite copies and device endurance. Do not infer 50 unique source files or whole-disk encryption. Public examples are adaptations, not the exact executed production scripts.
