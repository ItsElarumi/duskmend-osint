# Local Archive Inspection

## Earlier maintainer-reported results

The maintainer previously ran read-only archive inspection tools against a file named `duskmend-early-access-windows.zip`.

Reported results:

- 146 archive entries (as originally reported; the original counting convention was not preserved).
- Approximately 199.77 MB of uncompressed content, as originally reported; the original raw output and unit convention were not preserved.
- One apparent Unity game executable.
- One `UnityPlayer.dll`.
- Unity-related `*_Data`, Managed, Plugins, and Resources paths present.
- The archive inspector reported that all file entries were read without a reported read error.
- The distribution-layout checker reported no path warnings.

## Historical evidence status

These are **maintainer-provided observations**, not independent findings. At the time of this earlier report, no raw machine-readable report or cryptographic digest had been recorded in the repository. The archive itself is not included in this repository. A later maintainer-operated inspection is documented below; its raw CSV/JSON artefacts remain local and are intentionally excluded.

## What these checks do and do not establish

A successful ZIP read-through supports that the archive entries were readable by that tool at that time. A Unity-like directory structure supports the interpretation that the archive is packaged as a Unity Windows build.

These checks do **not** establish:
- that the game launches or works correctly;
- that files are free of malware or unwanted behaviour;
- that the download came from the genuine developer;
- that the developer has authorized redistribution;
- that the binary is signed or trustworthy.

## Requirements for independent reproduction

The maintainer-operated results below have not yet been independently reproduced. An independent reviewer should, where a verifiable copy of the same archive is available:

1. Record the archive filename, file size, SHA-256, and acquisition source.
2. Record the inspection tool/version and operating system.
3. Preserve their own inspection output and collection timestamp.
4. Compare the independently obtained hash, entry counts, and read results with E-007.
5. Document any differences and limitations.
6. Do not execute the game binary or publish copyrighted binaries or game assets.

## Maintainer-operated inspection — 2026-12-11

A subsequent local read-only inspection was completed using `scripts/Get-ArchiveReport.ps1`.

- Archive SHA-256: `86BA2B69C3BBC3194BD5CEB1FD62CE29B23CFB18F0113B1946057DFED7D96AA9`
- Archive size: 151,864,651 bytes.
- ZIP entries: 152.
- File entries: 146.
- Directory entries: 6.
- Total uncompressed file size: 209,474,922 bytes.
- All 146 file entries returned `READ_OK`.
- A separate case-insensitive PowerShell grouping check reported no duplicate archive paths; this check is not part of Get-ArchiveReport.ps1.
- Inspection generated at 2026-12-11 20:36:38 UTC.

The earlier report recorded 146 archive entries, but its counting convention and original raw output were not preserved. It cannot be conclusively reconciled with this later count of 152 ZIP entries (146 files and six directories).

This is a maintainer-operated static inspection. It does not establish that the executable or other contents are safe, authentic, or authorised for redistribution. No extraction or execution took place.

See `reports/ARCHIVE-INSPECTION-2026-12-11.md` for the public summary.

## Repeat inspection using revised report generator

A second maintainer-operated static inspection was completed on 2026-12-11 using the revised scripts/Get-ArchiveReport.ps1.

Results matched the earlier E-007 archive hash and recorded entry counts:

- Archive filename: duskmend-early-access-windows.zip.
- Archive SHA-256: 86BA2B69C3BBC3194BD5CEB1FD62CE29B23CFB18F0113B1946057DFED7D96AA9.
- Archive size: 151864651 bytes.
- ZIP entries: 152.
- File entries: 146.
- Directory entries: 6.
- Total uncompressed size: 209474922 bytes.
- Successful file reads: 146.
- Failed file reads: 0.
- Generated UTC: 2026-12-11T22:09:11.0895169Z.
- Duplicate path groups: zero, using case-insensitive PowerShell grouping of reported entry paths.
- Absolute archive path: not included in the JSON report.

The local raw report artefacts are archive-report-20261211-220910-983-894c26d9.json and archive-report-20261211-220910-983-894c26d9.csv. They remain excluded from version control and are not included in this public repository.

This repeat inspection provides a second maintainer-operated observation of the same archive hash and matching recorded results. It is not independent third-party verification. It is not independent third-party verification. Reading archive entries does not establish software safety, authenticity, launchability, or redistribution permission. No extraction or execution took place.
