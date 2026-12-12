# Archive Inspection - 11 December 2026

## Scope

A maintainer-operated, read-only inspection of the Windows Early Access ZIP archive for Duskmend: Shadow and Light.

The archive was read in place. It was not extracted, and the game executable was not run.

## Recorded archive metadata

| Property | Result |
|---|---:|
| Archive size | 151,864,651 bytes |
| Archive SHA-256 | `86BA2B69C3BBC3194BD5CEB1FD62CE29B23CFB18F0113B1946057DFED7D96AA9` |
| ZIP entries | 152 |
| File entries | 146 |
| Directory entries | 6 |
| Total uncompressed file size | 209,474,922 bytes |
| File entries read successfully | 146 |
| Failed file reads | 0 |
| Duplicate archive paths (separate case-insensitive check) | 0 |

Inspection report generated: `2026-12-11 20:36:38 UTC`.

## File extension summary

| Extension | Count |
|---|---:|
| `.dll` | 103 |
| `.ress` | 14 |
| `.assets` | 13 |
| No extension | 8 |
| `.resource` | 5 |
| `.exe` | 1 |
| `.config` | 1 |
| `.info` | 1 |

The counts cover the 146 file entries only; the six directory entries are excluded.

## Interpretation and limitations

- All 146 file entries were successfully read by the inspection script.
- Six directory entries account for the difference between 152 ZIP entries and 146 files.
- A separate case-insensitive PowerShell grouping check reported no duplicate archive paths. Duplicate-path detection is not implemented by Get-ArchiveReport.ps1.
- Earlier maintainer-reported layout observations recorded in E-006 were described as consistent with a Unity Windows distribution. They were not independently validated by the E-007 archive read-through.
- These results do not establish that the software is benign, malware-free, authentic, safe to execute, or authorised for redistribution.
- The inspection was performed locally by the project maintainer and has not been independently reproduced by a third party.
- The archive's SHA-256 identifies this particular byte sequence. A different archive may have a different hash.

## Reproduction

The inspection used the repository script:

`scripts/Get-ArchiveReport.ps1`

The generated CSV and JSON are local working artefacts and are not included in this public summary.

## Repeat inspection — 2026-12-11

A second maintainer-operated inspection was performed using the revised archive report generator.

- **Report generated UTC:** 2026-12-11T22:09:11.0895169Z.
- **Archive SHA-256:** 86BA2B69C3BBC3194BD5CEB1FD62CE29B23CFB18F0113B1946057DFED7D96AA9.
- **Archive size:** 151,864,651 bytes.
- **ZIP entries:** 152 total: 146 files and 6 directories.
- **Total uncompressed file size:** 209,474,922 bytes.
- **File reads:** 146 successful reads; zero failed reads.
- **Duplicate paths:** zero groups reported by a separate case-insensitive PowerShell grouping check; this check is not part of Get-ArchiveReport.ps1.
- **Privacy check:** The generated JSON report contained no absolute ArchivePath field.
- **Interpretation:** The repeat run produced matching archive identity and inspection results. It was performed by the project maintainer and is not independent third-party verification.

The raw CSV and JSON reports remain local and are not included in this public repository.
