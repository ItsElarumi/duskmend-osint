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

# DUSKMEND // Public-Source Investigation

**Maintained by:** Elarumi  
**Project status:** Initial collection  
**Repository visibility:** Public  
**Last reviewed:** 2026-12-12

A source-led review, with documented methods and limitations, of the publicly advertised *Duskmend: Shadow and Light* Windows Early Access build and its public distribution footprint.

> **Important:** This repository is not a malware verdict, a developer attribution report, or an accusation. A new domain, an unfamiliar download host, or a reputation warning is not proof of malicious activity. Findings are labelled by evidence strength and are updated when independently verifiable material becomes available.

## Scope

- Public game announcements and official project pages.
- Publicly advertised distribution links and their redirect destinations, when safely verifiable.
- Domain registration and publicly available DNS/TLS/hosting observations.
- Download provenance, archive structure, cryptographic hashes, and static file metadata.
- Reproducible, non-invasive reputation checks and source cross-checking.
- A dated record of claims, observations, limitations, and unresolved questions.

## Out of scope

- Identifying, locating, profiling, or exposing private individuals.
- Private accounts, personal contact details, credentials, or non-public records.
- Intrusive scanning, exploitation, bypassing access controls, or contacting systems without authorization.
- Rehosting game binaries, copyrighted assets, or private material.
- Declaring a file safe solely because an antivirus scan is clean, or malicious solely because a reputation service flags it.

## Current high-level status

| Area | Current assessment |
|---|---|
| Public project identity | A public profile advertises *Duskmend: Shadow and Light* as a hand-drawn metroidvania with free Windows Early Access. |
| Download destination | A shortened link is advertised; its final destination has not yet been independently confirmed in this project. |
| Website reputation | A third-party report categorises the site as an Emerging Website and notes recent registration and limited independent reputation data. This is not proof of maliciousness. |
| Local archive inspection | A maintainer-operated inspection recorded the archive SHA-256, 152 ZIP entries (146 files and 6 directories), and successful reads of all 146 file entries. It has not been independently reproduced. |
| Launch/runtime behaviour | Not established. |
| Redistribution permission | Not established. |

See [the evidence register](evidence/REGISTER.md), [the timeline](timeline/TIMELINE.md), and [the technical notes](technical/ARCHIVE-INSPECTION.md).

## Evidence handling

Each item should include:
1. A stable source URL and access date.
2. The exact claim or observation supported.
3. Whether it is first-party, third-party, or maintainer-provided.
4. Limitations and alternative explanations.
5. A confidence label: **Confirmed**, **Supported**, **Unverified**, **Contradicted**, or **Unknown**.

Do not silently upgrade an unverified lead into a fact. Preserve original reports and hashes when available. A SHA-256 hash identifies a particular file byte sequence; it does not establish authenticity, safety, or authorisation. Maintainer-generated results must not be described as independent verification. Avoid publishing personal data.

## Reproduction

The repository documents the methods and scripts used for local archive inspection. The results presented here were generated by the project maintainer and have not been independently reproduced. Third-party source observations are reported with their stated limitations; this project does not claim independent verification where source captures or independent reproduction are unavailable.

The scripts in `scripts/` perform passive checks of files supplied by the operator. They do not execute inspected game binaries or modify inspected input files. They may create report files or other output artefacts. Review each script before running. Do not execute an untrusted game binary as part of this investigation.

## Disclaimer

This is an unaffiliated research project. It is not affiliated with the game developer, any distribution platform, or any security vendor. Names and marks belong to their respective owners. No conclusion about intent, authorship, or maliciousness should be inferred beyond the evidence explicitly documented here.

## Contributions

Corrections should include a source URL, capture date, and a concise explanation. Do not submit private personal information, leaked data, credentials, or copyrighted game files.

## Reports, sources and tools

- [Initial findings](reports/INITIAL-FINDINGS.md)
- [Archive inspection report](reports/ARCHIVE-INSPECTION-2026-12-11.md)
- [Source register](sources/SOURCE-REGISTER.md)
- [Archive inspection script](scripts/Get-ArchiveReport.ps1)
- [SHA-256 file inventory script](scripts/hash-files.ps1)

## Third-party executable examination

A third-party researcher reported conducting a static examination of `duskmend/duskmend.exe` after receiving the original archive from the investigation maintainer. The executable's SHA-256 was subsequently calculated directly from the archive entry and matched the hash in the researcher's report.

The supplied VirusTotal report records detections by AliCloud, Rising and Tencent, along with executable tags. Separately supplied material contains DNS/TLS observations involving Discord and GoFile; their originating report has not been verified. The VirusTotal detections and tags are report observations, not proof of malicious functionality. The separately supplied DNS/TLS observations have unverified provenance and do not, by themselves, establish malicious communication or data exfiltration.

Separately, the third-party researcher reported unusual packaged resources, including `horde_nights.bin`, `salt.bin` and `icudtl.dat.bak`, and described observations from the small `boot.js` file. These static observations have not yet been independently reproduced by the maintainer. The researcher also cautioned that some installer-related indicators may be normal installer behaviour.

The investigation therefore treats the executable as suspicious and requiring further examination, not as conclusively confirmed malware. See [E-008 in the evidence register](evidence/REGISTER.md).
