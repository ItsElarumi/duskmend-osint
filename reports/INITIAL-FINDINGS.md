# Initial Findings Report

**Project:** Duskmend: Shadow and Light
**Report date:** 2026-12-11
**Prepared by:** Elarumi
**Status:** Preliminary

## 1. Purpose

This report records the initial public-source and static archive observations
concerning the Windows Early Access distribution of Duskmend: Shadow and Light.

It is not a malware verdict, developer attribution report, or accusation.

## 2. Public project information

The public project profile describes Duskmend as a hand-drawn metroidvania
and advertises a free Windows Early Access version.

Evidence: E-001.

## 3. Distribution route

A shortened URL was publicly advertised as a download route.

Its final destination was not independently confirmed during the initial review.

Evidence: E-002.

## 4. Domain reputation

A third-party Gridinsoft report reviewed during the initial investigation
categorised duskmend.com as an "Emerging Website".

The report noted recent domain registration and limited independent
reputation information.

This is a third-party risk signal, not proof of malware or malicious intent.

Evidence: E-003 and E-004.

## 5. Archive observations

A maintainer-operated, read-only inspection of the Windows Early Access ZIP archive was completed on 2026-12-11.

- Archive size: 151,864,651 bytes.
- Archive SHA-256: `86BA2B69C3BBC3194BD5CEB1FD62CE29B23CFB18F0113B1946057DFED7D96AA9`.
- ZIP entries: 152, comprising 146 files and 6 directories.
- File entries read successfully: 146 (`READ_OK`).
- Failed file reads: 0.
- Duplicate archive paths: zero groups reported by a separate case-insensitive PowerShell grouping check; this check is not part of Get-ArchiveReport.ps1.
- Total uncompressed file size: 209,474,922 bytes.
- Inspection method: `scripts/Get-ArchiveReport.ps1`.

The earlier layout observations recorded in E-006 include paths consistent with a Unity Windows build; those observations were not independently validated by E-007. The archive read-through was performed by the project maintainer and has not been independently reproduced by a third party.

The archive was read in place. It was not extracted, and the executable was not run.

These results describe archive structure and readability only. They do not establish that the software is benign, malware-free, authentic, safe to execute, or authorised for redistribution.

Evidence:
- **E-007** supports the archive hash, size, entry counts, file-read results, duplicate-path result, and exact uncompressed byte count recorded above.
- **E-005** preserves an earlier approximate archive observation; its original raw output is not included in this repository.
- **E-006** preserves earlier Unity-layout and path-warning observations. Those earlier checks have not been independently reproduced by the E-007 inspection.

See `reports/ARCHIVE-INSPECTION-2026-12-11.md` for the E-007 inspection summary.

## 6. Outstanding questions

1. What is the final destination of the advertised download URL?
2. Is the website demonstrably controlled by the public project publisher?
3. Can an independent party reproduce the published archive SHA-256, or can the publisher provide an official hash or signature?
4. Does the publisher provide clear distribution and licensing terms?
5. Can the archive inspection results be independently reproduced?

## 7. Conclusion

The available material supports documenting the public project description,
advertised distribution route, third-party reputation report, and
maintainer-inspected archive structure and readability.

It does not establish whether the game is safe or unsafe.

Further passive verification is required before stronger conclusions
can be justified.

## 8. Evidence policy

This investigation uses public sources and static inspection.
It does not require intrusive scanning, exploitation, private-account access,
or execution of unknown downloaded software.
