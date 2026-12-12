<div align="center">

# DUSKMEND // PUBLIC-SOURCE INVESTIGATION

**An independent, evidence-led investigation into the public distribution footprint of _Duskmend: Shadow and Light_.**

[![Research](https://img.shields.io/badge/Research-Independent-7c3aed)](https://github.com/ItsElarumi/duskmend-osint)
[![Evidence](https://img.shields.io/badge/Evidence-Source--led-2563eb)](evidence/REGISTER.md)
[![Status](https://img.shields.io/badge/Status-Ongoing-f59e0b)](timeline/TIMELINE.md)

Maintained by **[Elarumi](https://github.com/ItsElarumi)**

</div>

> [!CAUTION]
> **INDEPENDENT RESEARCH - NO AFFILIATION OR ENDORSEMENT**
>
> This repository is an independent research project. It is **not affiliated with, associated with, authorised by, sponsored by, or endorsed by** Duskmend, its developers, publishers, distributors, owners, or any other third party mentioned in this repository, unless explicitly stated otherwise.
>
> This research is published in good faith for **investigative, educational, informational, documentation, and public-interest purposes**. Its aim is to examine available information, document observations, preserve relevant evidence, and encourage informed assessment.
>
> The inclusion of a company, product, service, domain, individual, file, or other entity does not imply wrongdoing. Findings are presented according to their available sources and verification status. Third-party reports, security-tool detections, indicators, and unverified observations must not be interpreted as conclusive proof of malicious activity.
>
> This repository does not claim to provide an official security assessment, certification, or definitive malware classification. Information may be incomplete, change over time, or require further independent verification.
>
> All third-party names, logos, trademarks, and other intellectual property remain the property of their respective owners. Their inclusion is for identification and research purposes only and does not imply permission, partnership, or endorsement.
>
> The maintainer makes no guarantee that the information is complete or error-free. Readers should exercise their own judgement and follow applicable laws when using this research.

---

## Contents

- [About this investigation](#about-this-investigation)
- [Project status](#project-status)
- [Investigation scope](#investigation-scope)
- [Current findings](#current-findings)
- [Open research questions](#open-research-questions)
- [Research roadmap](RESEARCH-ROADMAP.md)
- [Archive inspection](#archive-inspection)
- [Third-party executable examination](#third-party-executable-examination)
- [Discord account-compromise reports](#discord-account-compromise-reports)
- [Evidence and confidence](#evidence-and-confidence)
- [Methodology](#methodology)
- [Repository structure](#repository-structure)
- [Reproduction and technical notes](#reproduction-and-technical-notes)
- [Safety, privacy and responsible research](#safety-privacy-and-responsible-research)
- [Corrections and contributions](#corrections-and-contributions)
- [Sources and further reading](#sources-and-further-reading)
- [Credits](#credits)

---

## About this investigation

This repository documents an independent review of the publicly advertised Windows Early Access distribution of **_Duskmend: Shadow and Light_**.

The investigation focuses on publicly available project information, advertised distribution routes, domain-reputation observations, archive structure, cryptographic hashes, and third-party-reported static examination findings.

The objective is to establish a transparent record of:

- What has actually been observed.
- Where each observation originated.
- Which results have been reproduced.
- Which claims remain unverified.
- What questions remain unanswered.

This is an evidence-led research project, not an attempt to establish guilt, identify private individuals, or make unsupported claims about a developer or product.

## Project status

| Detail | Current status |
|---|---|
| Project | Independent public-source investigation |
| Subject | Duskmend: Shadow and Light |
| Platform examined | Windows Early Access distribution |
| Maintainer | Elarumi |
| Repository visibility | Public |
| Research status | Ongoing / preliminary |
| Last reviewed | 2026-12-12 |
| Latest evidence entry | E-008 |

**Current overall assessment:** The available information justifies continued cautious examination. It does not establish that the game is malicious, safe, or unsafe.

## Investigation scope

### Included

- Public project announcements and publicly accessible project pages.
- Publicly advertised distribution links and available redirect information.
- Public domain registration and reputation observations.
- Public DNS, TLS and hosting information where verifiable.
- Download provenance and archive metadata.
- Cryptographic hashes and static file metadata.
- Third-party security reports, with source attribution.
- Reproducible, non-invasive technical observations.
- A dated record of evidence, limitations and unresolved questions.

### Excluded

- Identifying, locating or profiling private individuals.
- Publishing private contact details, credentials or personal information.
- Accessing private accounts or non-public records.
- Intrusive scanning, exploitation or bypassing access controls.
- Executing unknown downloaded software as an investigative shortcut.
- Redistributing game binaries, copyrighted assets or private material.
- Treating antivirus detections as definitive malware verdicts.

## Current findings

The following table summarises the current state of the investigation. It is not a final verdict.

| Area | Current observation | Status | Evidence / source |
|---|---|---|---|
| Public project identity | A public profile advertises a hand-drawn metroidvania and free Windows Early Access. | Supported | E-001 in the [Evidence Register](evidence/REGISTER.md); [S-001](sources/SOURCE-REGISTER.md#source-register) |
| Advertised download route | A shortened URL was publicly advertised. Its final destination has not been independently confirmed in this project. | Unverified | E-002 in the [Evidence Register](evidence/REGISTER.md); S-001, S-004 |
| Website reputation | A third-party report describes the domain as an Emerging Website and notes recent registration and limited reputation data. | Third-party observation | E-004 in the [Evidence Register](evidence/REGISTER.md); S-002 |
| Archive identity and readability | The maintainer recorded the original archive's SHA-256 and successfully read 146 file entries. | Maintainer-observed | [E-007](evidence/REGISTER.md#e-007) |
| Earlier archive observations | Earlier maintainer-reported layout and archive observations remain documented with their limitations. | Historical / unverified | E-005, E-006 in the [Evidence Register](evidence/REGISTER.md) |
| Executable identity and analysis | The executable hash matched the hash supplied by a third-party researcher; detailed analysis remains third-party reported. | Hash-matched / third-party reported | [E-008](evidence/REGISTER.md) |
| Discord account-compromise reports | Participant-supplied screenshots show a claim of hacking and reports of possible account compromise. | Unverified screenshot observations | [E-009](evidence/REGISTER.md); [S-005](sources/SOURCE-REGISTER.md) |
| Runtime behaviour | No verified runtime assessment is available in this investigation. | Unknown | No conclusive evidence recorded |
| Redistribution permission | No verified permission to redistribute the game or its assets has been established. | Unknown | No authoritative permission recorded

For the supporting records, see the [Evidence Register](evidence/REGISTER.md) and [Public Timeline](timeline/TIMELINE.md).

## Open research questions

The following questions identify gaps in the current evidence. They are research priorities, **not allegations or conclusions**. A question should only be marked resolved when the supporting evidence, source and limitations have been documented in the relevant research records.

1. **Advertised download destination:** Can the final destination of the publicly advertised shortened download link be established from a reliable, independently verifiable source?
2. **Third-party executable observations:** Can the reported static-analysis observations be independently reproduced against the same SHA-256-identified executable?
3. **Packaged resource files:** What can be established about the purpose and format of the reported unusual packaged resources through safe, non-executing examination?
4. **Public network observations:** Can the reported DNS and TLS observations be traced to their original report and independently corroborated, with sufficient context to avoid over-interpreting them?
5. **Runtime behaviour:** Is there reliable, safely obtained evidence that clarifies application behaviour without requiring readers to execute unknown software?
6. **Redistribution permission:** Is there an authoritative licence or explicit permission covering redistribution of the game, executable or associated assets?

Progress should be recorded in the [Evidence Register](evidence/REGISTER.md), [Source Register](sources/SOURCE-REGISTER.md) and [Public Timeline](timeline/TIMELINE.md), as appropriate. If a question cannot be answered, that limitation should remain visible rather than being replaced with speculation.

The [Research Roadmap](RESEARCH-ROADMAP.md) tracks each question, its current status, required evidence and completion criteria.

## Archive inspection

A maintainer-operated, read-only inspection of the original Windows Early Access ZIP archive was documented on 2026-12-11.

### Recorded archive metadata

| Property | Recorded result |
|---|---:|
| Archive size | 151,864,651 bytes |
| ZIP entries | 152 |
| File entries | 146 |
| Directory entries | 6 |
| Total uncompressed file size | 209,474,922 bytes |
| Successful file reads | 146 |
| Failed file reads | 0 |
| Duplicate path groups | 0, from a separate case-insensitive check |

**Archive SHA-256:**

```text
86BA2B69C3BBC3194BD5CEB1FD62CE29B23CFB18F0113B1946057DFED7D96AA9
```

The archive was inspected in place. It was not extracted, and the game executable was not run.

A repeat inspection using the revised report generator produced matching archive identity and recorded results. Both inspections were performed by the maintainer; they are not independent third-party verification.

These results establish recorded archive readability and metadata only. They do not establish software safety, authenticity, launchability, or redistribution permission.

Read the full [Archive Inspection Report](reports/ARCHIVE-INSPECTION-2026-12-11.md) and [Technical Archive Notes](technical/ARCHIVE-INSPECTION.md).

## Third-party executable examination

A third-party researcher reported examining the executable from the original archive using static analysis on Linux, without executing it.

The maintainer subsequently calculated the SHA-256 of the executable entry directly from the original ZIP archive. It matched the hash supplied in the third-party analysis.

### Executable identity

| Property | Value |
|---|---|
| Archive entry | `duskmend/duskmend.exe` |
| Executable size | 116,550,898 bytes |
| SHA-256 | `21311B3FF20C8081A2C946A95648CCCA68077F7D134900949F8C0250E3AEA3E6` |
| Identity comparison | Match with the third-party supplied hash |

### Reported observations

The supplied VirusTotal report lists detections from AliCloud, Rising and Tencent. It also records executable tags and identifies the file as an unsigned PE32 NSIS installer.

Separately, the researcher reported:

- Packaged resources they considered unusual, including `horde_nights.bin`, `salt.bin` and `icudtl.dat.bak`.
- An interpretation that `salt.bin` might be associated with an encrypted payload. This has not been independently verified.
- Limited observations from the small `boot.js` file.
- No obvious URLs, webhooks, Discord integration or cookie/token collection in that particular file.
- Network indicators involving Discord and GoFile in separately supplied material whose originating report has not been verified.

### Important limitations

These observations must remain attributed to their respective sources.

- Antivirus detections are not conclusive proof of malicious functionality.
- Installer-related tags may have benign explanations.
- A limited examination of one JavaScript file cannot establish the behaviour of the complete application.
- Network indicators do not, by themselves, prove malicious communication or data exfiltration.
- The maintainer has not independently reproduced the detailed third-party analysis.

**Assessment:** Suspicious and deserving of further non-executing examination. No definitive malware classification is made.

Full documentation: [E-008 — Third-party executable examination](evidence/REGISTER.md#e-008--third-party-static-examination-of-the-original-executable).


## Discord account-compromise reports

Four participant-supplied screenshots reviewed on 2026-12-12 show a Discord message in which an account claims to be a hacker and asks whether an executable was opened. The conversation also contains a participant's report that friends said an account had been hacked, and a separate mention of another allegedly compromised account.

These screenshots are **unverified user-supplied observations**, not authenticated platform records. They do not establish that any account was compromised, who controlled an account when the messages were sent, that an executable was opened, that data was accessed, or that the executable caused an account compromise. The screenshots do not establish a connection between the executable mentioned in the conversation and the Duskmend sample examined elsewhere in this repository.

The original screenshots are not published because they contain third-party account identifiers, profile images, biographical information and social-graph details. The public report uses neutral Account A/B/C placeholders and records the limitations without identifying the account holders.

See [E-009 in the Evidence Register](evidence/REGISTER.md), [S-005 in the Source Register](sources/SOURCE-REGISTER.md), and the [Preliminary Discord Screenshot Review](reports/DISCORD-ACCOUNT-COMPROMISE-OBSERVATIONS-2026-12-12.md).

## Evidence and confidence

The investigation separates direct observations, reported findings and interpretations.

| Label | Meaning |
|---|---|
| **Confirmed** | Directly reproduced from a primary source or artifact with sufficient capture details. |
| **Supported** | A credible source supports the observation, but limitations or missing independent corroboration remain. |
| **Unverified** | Reported or observed once without sufficient independent reproduction. |
| **Contradicted** | Reliable evidence conflicts with the claim. |
| **Unknown** | Available evidence is insufficient to reach a conclusion. |

Every evidence entry should identify its source, type, observation, status and limitations.

A SHA-256 hash identifies a particular byte sequence. It does not prove authenticity, safety, ownership or authorisation.

Maintainer-generated results must not be described as independent verification.

See the complete [Evidence Register](evidence/REGISTER.md).

## Methodology

This project follows a source-led, passive-first approach.

1. **Collect:** Record publicly available sources and their access dates.
2. **Preserve:** Record relevant observations, metadata and hashes where appropriate.
3. **Attribute:** Identify whether information is first-party, third-party or maintainer-generated.
4. **Verify:** Reproduce observations where practical and lawful.
5. **Assess:** Separate direct facts from interpretations and hypotheses.
6. **Document:** Record limitations, disagreements and unanswered questions.
7. **Update:** Correct the record when new verifiable evidence becomes available.

The project follows these principles:

- Public sources only.
- Minimise personal data.
- Prefer passive collection.
- Record reproducible methods.
- Avoid unsupported accusations.
- Respect copyright and distribution rights.
- Keep uncertainty visible.

Read the full [Methodology](METHODOLOGY.md).

## Repository structure

```text
duskmend-osint/
│
├── README.md
├── CHANGELOG.md
├── METHODOLOGY.md
├── RESEARCH-ROADMAP.md
│
├── evidence/
│   └── REGISTER.md
│
├── reports/
│   ├── INITIAL-FINDINGS.md
│   ├── ARCHIVE-INSPECTION-2026-12-11.md
│   └── DISCORD-ACCOUNT-COMPROMISE-OBSERVATIONS-2026-12-12.md
│
├── scripts/
│   ├── Get-ArchiveReport.ps1
│   └── hash-files.ps1
│
├── sources/
│   └── SOURCE-REGISTER.md
│
├── technical/
│   └── ARCHIVE-INSPECTION.md
│
└── timeline/
    └── TIMELINE.md
```

### Important files

| File | Purpose |
|---|---|
| [README.md](README.md) | Project overview and current status |
| [CHANGELOG.md](CHANGELOG.md) | Dated project updates |
| [METHODOLOGY.md](METHODOLOGY.md) | Research principles, source preservation and verification methods |
| [RESEARCH-ROADMAP.md](RESEARCH-ROADMAP.md) | Open questions, priorities, evidence requirements and completion criteria |
| [evidence/REGISTER.md](evidence/REGISTER.md) | Evidence IDs, sources and limitations |
| [timeline/TIMELINE.md](timeline/TIMELINE.md) | Dated events and research activity |
| [sources/SOURCE-REGISTER.md](sources/SOURCE-REGISTER.md) | Public sources consulted |
| [reports/INITIAL-FINDINGS.md](reports/INITIAL-FINDINGS.md) | Preliminary investigation findings |
| [reports/ARCHIVE-INSPECTION-2026-12-11.md](reports/ARCHIVE-INSPECTION-2026-12-11.md) | Detailed archive inspection summary |
| [reports/DISCORD-ACCOUNT-COMPROMISE-OBSERVATIONS-2026-12-12.md](reports/DISCORD-ACCOUNT-COMPROMISE-OBSERVATIONS-2026-12-12.md) | Preliminary, privacy-preserving review of participant-supplied Discord screenshots |
| [technical/ARCHIVE-INSPECTION.md](technical/ARCHIVE-INSPECTION.md) | Technical inspection notes |

## Reproduction and technical notes

The repository includes PowerShell scripts for local, non-executing file examination:

- [`Get-ArchiveReport.ps1`](scripts/Get-ArchiveReport.ps1) — read-only ZIP archive inspection and reporting.
- [`hash-files.ps1`](scripts/hash-files.ps1) — SHA-256 file inventory generation.

These scripts are intended to examine files supplied by the operator. They do not execute inspected game binaries.

Review scripts before using them. Understand their input requirements, output behaviour and limitations.

The archive inspection reports and raw CSV/JSON artefacts are not all included in the public repository. Their absence is documented where relevant.

No claim of independent reproduction should be made unless an independent reviewer has actually repeated the relevant procedure and documented their results.

## Safety, privacy and responsible research

This project is intended to document public information and technical observations responsibly.

**The investigation does not require anyone to run the game or an unknown executable.**

Please:

- Do not execute suspicious files to reproduce a finding.
- Do not disable security protections.
- Do not publish passwords, tokens, private contact information or personal records.
- Do not upload private or copyrighted files to public analysis services.
- Do not attempt unauthorised access, exploitation or intrusive scanning.
- Do not redistribute the game, executable or copyrighted assets without permission.
- Do not interpret a reputation score or antivirus detection as a final verdict.

The original archive and executable are not distributed through this repository.

## Corrections and contributions

Corrections and evidence-based improvements are welcome.

A useful correction should include:

1. The relevant evidence ID or README section.
2. A public source URL or reproducible observation.
3. The date the information was collected.
4. A concise explanation of the correction.
5. Any relevant limitations or alternative explanations.

Do not submit private personal information, credentials, leaked data, or copyrighted game files.

The maintainer may decline submissions that cannot be verified or that introduce privacy, safety or legal concerns.

## Confidentiality and privacy

- [Repository Confidentiality and Responsible-Handling Notice](legal/REPOSITORY-CONFIDENTIALITY-NOTICE.md)
- [Confidentiality and Non-Disclosure Agreement Template](legal/CONFIDENTIALITY-AGREEMENT-TEMPLATE.md)

The notice describes responsible handling expectations; it does not create an NDA merely by viewing this public repository. The agreement template is for separate, voluntary agreement between identified parties. Do not publish completed agreements or private personal details in this repository.

## Sources and further reading

### Public project and domain sources

- [Duskmend public profile on X](https://x.com/duskmend)
- [Duskmend website](https://duskmend.com)
- [Gridinsoft domain reputation report](https://gridinsoft.com/online-virus-scanner/url/duskmend.com)
- **Advertised shortened URL (destination unverified):** `https://t.co/hmQn2rdpcM`

### Internal research records

- [Evidence Register](evidence/REGISTER.md)
- [Source Register](sources/SOURCE-REGISTER.md)
- [Public Timeline](timeline/TIMELINE.md)
- [Initial Findings Report](reports/INITIAL-FINDINGS.md)
- [Archive Inspection Report](reports/ARCHIVE-INSPECTION-2026-12-11.md)
- [Discord Account-Compromise Screenshot Review](reports/DISCORD-ACCOUNT-COMPROMISE-OBSERVATIONS-2026-12-12.md)
- [Technical Archive Notes](technical/ARCHIVE-INSPECTION.md)
- [Methodology](METHODOLOGY.md)
- [Research Roadmap](RESEARCH-ROADMAP.md)
- [Changelog](CHANGELOG.md)

### Project links

- [GitHub repository](https://github.com/ItsElarumi/duskmend-osint)
- [Maintainer GitHub profile](https://github.com/ItsElarumi)

---

## Credits

- **Research and documentation:** Elarumi
- **Project:** DUSKMEND // Public-Source Investigation
- **Purpose:** Independent investigation, education and documentation
- **Status:** Ongoing

<div align="center">

---

*Published by your favourite e-girl: **Elarumi** 💜*

*Evidence over assumptions. Sources over speculation. Curiosity with responsibility.*

**Beyond the Game. Beyond the Noise.**

</div>
