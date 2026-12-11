# DUSKMEND // Public-Source Investigation

**Maintained by:** Elarumi  
**Project status:** Initial collection  
**Repository visibility:** Public  
**Last reviewed:** 2026-12-11

A source-led, reproducible review of the publicly advertised *Duskmend: Shadow and Light* Windows Early Access build and its public distribution footprint.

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
| Website reputation | A third-party report describes the domain as recently registered and gives a cautionary/uncertain assessment. This is not proof of maliciousness. |
| Local archive inspection | The maintainer previously reported a successful read-only ZIP integrity check and a Unity-oriented structure check. These are maintainer-provided observations, not independent verification. |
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

Do not silently upgrade an unverified lead into a fact. Preserve original reports and hashes when available. Avoid publishing personal data.

## Reproduction

The scripts in `scripts/` are intended for passive, read-only checks of files and URLs supplied by the operator. Review them before running. Do not execute an untrusted game binary as part of this investigation.

## Disclaimer

This is an independent research project. It is not affiliated with the game developer, any distribution platform, or any security vendor. Names and marks belong to their respective owners. No conclusion about intent, authorship, or maliciousness should be inferred beyond the evidence explicitly documented here.

## Contributions

Corrections should include a source URL, capture date, and a concise explanation. Do not submit private personal information, leaked data, credentials, or copyrighted game files.
