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

### E-009 — User-supplied Discord account-compromise screenshots (2026-12-12)

- **Source:** Four screenshots supplied to the maintainer by a participant; see S-005.
- **Type:** User-supplied screenshot observations / incident lead.
- **Observation:** The screenshots show a Discord message in which an account claims to be a hacker and asks whether an executable was opened. The conversation includes a statement that the sender did not obtain the recipient's data. A participant reports that friends said an account had been hacked and separately mentions another allegedly hacked account. The screenshots also show profile views for different accounts.
- **Participant-recorded time:** A message in the screenshot records 12:43 PM on Saturday, 2026-12-12. Visible device/app times range approximately 12:41–12:45. Timezone, device clock accuracy and original capture metadata are not independently established.
- **Status:** Unverified; screenshot content only.
- **What this supports:** That the supplied screenshots display these messages and profile views, and that a participant reported possible account compromise.
- **What it does not establish:** Actual account compromise, message authorship, account ownership at the time, executable execution, data access or exfiltration, causation, impersonation, or a connection between the discussed executable and the Duskmend sample.
- **Privacy handling:** Public report uses Account A/B/C placeholders. Original screenshots are not committed because they contain account identifiers, profile images, biographical details and social-graph information about third parties.
- **Assessment:** Preserve as an unverified lead only. No allegation or attribution is made.
- **Detailed report:** `reports/DISCORD-ACCOUNT-COMPROMISE-OBSERVATIONS-2026-12-12.md`.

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

### E-008 — Third-party static examination of the original executable

- **Sample:** `duskmend/duskmend.exe`, contained in the early-access ZIP archive.
- **Executable SHA-256:** `21311B3FF20C8081A2C946A95648CCCA68077F7D134900949F8C0250E3AEA3E6`.
- **Executable size:** 116,550,898 bytes.
- **Identity verification:** The maintainer computed the SHA-256 of the executable entry directly from the original ZIP archive. It matched the hash supplied in the third-party analysis.
- **Archive SHA-256:** `86BA2B69C3BBC3194BD5CEB1FD62CE29B23CFB18F0113B1946057DFED7D96AA9`.
- **Analysis attribution:** A third-party researcher supplied static-analysis observations after receiving a copy of the original ZIP from the maintainer. The researcher reported examining the executable on Linux without executing it.
- **Supplied VirusTotal report findings:** The supplied report lists detections by AliCloud (`Miner:Win/Miner.gyf`), Rising (`Trojan.Miner!8.EA1 (CLOUD)`) and Tencent (`Win32.Trojan.Stealer.RydQ`). The report also identifies the file as an unsigned PE32 NSIS installer and lists tags including persistence, self-delete, debug-environment detection and network-adapter checks. These are report contents, not independently verified behaviour.
- **Researcher-reported packaged-resource observations:** The researcher reported resources they considered unusual, named `horde_nights.bin`, `salt.bin` and `icudtl.dat.bak`. The researcher interpreted `salt.bin` as potentially being associated with an encrypted payload; this interpretation has not been independently verified.
- **Researcher-reported `boot.js` observations:** The researcher described the file as approximately 11 KB and reported finding no obvious URLs, webhooks, Discord integration or cookie/token collection in that file. This limited observation does not establish the behaviour of the complete application or installer.
- **Third-party-supplied network indicators (source unverified):** The supplied material records DNS and TLS observations involving Discord and GoFile domains, including file-storage-related signatures for GoFile. These observations do not, by themselves, establish malicious communication or data exfiltration.
- **Limitations:** The detailed findings are attributed to the third-party researcher and have not yet been independently reproduced by the maintainer. The original third-party analysis export and complete extraction records are not currently part of this evidence entry. Antivirus detections and static indicators are not conclusive proof of malicious functionality.
- **Assessment:** Suspicious; further non-executing examination is warranted. No definitive malware classification is made by this entry.
- **Status:** Executable identity matched; analytical findings remain third-party reported observations.
