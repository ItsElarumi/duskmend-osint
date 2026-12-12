# Evidence Register

Access/review date for this initial register: **2026-12-11 (UTC)**.

| ID | Source | Type | Recorded observation | Status | Limitations |
|---|---|---|---|---|---|
| E-001 | https://x.com/duskmend | Public project profile | Public profile text describes *Duskmend* as a hand-drawn metroidvania and advertises free Windows Early Access. | Supported | A profile's self-description does not independently verify ownership of other linked domains or the safety of a download. |
| E-002 | https://t.co/hmQn2rdpcM | Advertised shortened URL | The profile's public posts advertise this shortened URL as a download route. | Unverified | Final redirect destination was not resolved during initial review. Do not treat the short URL as a verified download. |
| E-003 | https://duskmend.com | Website/domain | The domain is referenced in a third-party reputation report associated with the project. | Supported | Domain ownership/control and current content require further independent confirmation. |
| E-004 | https://gridinsoft.com/online-virus-scanner/url/duskmend.com | Third-party reputation report | The report records a first-check timestamp of 2026-12-05 07:33 (timezone not stated), categorises the site as Emerging Website, and notes recent registration and limited independent reputation data. | Supported | Reputation scores are automated/third-party signals, not proof of malware or intent. |
| E-005 | Maintainer-provided local inspection output | Local archive observation | Maintainer reported 146 archive entries, approximately 199.77 MB uncompressed, and successful read-through of archive entries. | Unverified | Original archive, exact hash, tool version, and raw output are not included in this repository; this is not independently reproducible yet. |
| E-006 | Maintainer-provided distribution checker output | Local archive observation | Maintainer reported Unity-related layout indicators (executable, UnityPlayer.dll, *_Data, Managed, Plugins, Resources) and no path warnings. | Unverified | Structure checks do not prove the program launches, is benign, or may legally be redistributed. |

**Historical clarification — E-005 and E-007:** E-005 preserves the earlier maintainer report of 146 archive entries and an approximate uncompressed size. The later inspection recorded in E-007 distinguishes 146 file entries from 152 total ZIP entries, including six directories, and provides the exact uncompressed byte count. E-005 remains an earlier report; E-007 records the later maintainer-operated inspection. These results do not constitute independent verification by a third party.

**Historical size-unit note:** E-005 used the approximate figure "199.77 MB" without recording whether MB meant decimal megabytes or mebibytes (MiB). The original unit convention is unknown. E-007 records the later inspection's exact uncompressed size in bytes; the earlier approximate figure should not be treated as an independently verified conversion.

## Evidence confidence definitions

- **Confirmed:** directly reproduced from a primary source or artifact, with sufficient capture details.
- **Supported:** a credible source supports the observation, but independent corroboration or a limitation remains.
- **Unverified:** reported or observed once but not independently reproducible.
- **Contradicted:** reliable evidence conflicts with the claim.
- **Unknown:** evidence is currently insufficient.

## Collection notes

- Preserve the original URL and any redirect chain separately.
- Record UTC timestamps and tool versions.
- Never upload the game's executable, DLLs, private information, or credentials.
- For file analysis, publish SHA-256 values and metadata only where lawful and appropriate.

### E-007 — Maintainer-operated local static archive inspection (2026-12-11)

- **Status:** Supported — directly observed by the maintainer; not independently reproduced.
- **Archive SHA-256:** `86BA2B69C3BBC3194BD5CEB1FD62CE29B23CFB18F0113B1946057DFED7D96AA9`
- **Archive size:** 151,864,651 bytes.
- **ZIP entries:** 152 total: 146 files and 6 directories.
- **File reads:** 146 `READ_OK`; zero failed file reads.
- **Duplicate paths:** none reported by a separate case-insensitive PowerShell grouping check; this check is not part of Get-ArchiveReport.ps1.
- **Total uncompressed file size:** 209,474,922 bytes.
- **Inspection time:** 2026-12-11 20:36:38 UTC.
- **Method:** `scripts/Get-ArchiveReport.ps1`; read-only ZIP inspection, no extraction or execution.
- **Repeat inspection:** 2026-12-11 using the revised archive report generator.
- **Repeat report generated UTC:** 2026-12-11T22:09:11.0895169Z.
- **Repeat report files (local, ignored):** archive-report-20261211-220910-983-894c26d9.json and archive-report-20261211-220910-983-894c26d9.csv.
- **Repeat result:** Same archive SHA-256, 152 entries, 146 files, 6 directories, 209,474,922 uncompressed bytes, 146 successful reads and zero failed reads.
- **Repeat duplicate-path check:** Zero duplicate groups using a separate case-insensitive PowerShell grouping check; this check is not part of Get-ArchiveReport.ps1.
- **Privacy check:** The repeat JSON report contains no absolute ArchivePath field.
- **Limitations:** This verifies readability and recorded archive metadata, not software safety, authenticity, launchability, or redistribution rights. The result was produced by the project maintainer, not an independent third party.
- **Public summary:** `reports/ARCHIVE-INSPECTION-2026-12-11.md`
