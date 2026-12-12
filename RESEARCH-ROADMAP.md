# Research Roadmap

**Project:** Duskmend: Shadow and Light — public-source investigation  
**Maintainer:** Elarumi  
**Status:** Active / preliminary  
**Last reviewed:** 2026-12-12

This roadmap tracks research priorities, the evidence needed to address them, known limitations and completion criteria. It is a planning document, not a statement that any unresolved concern is true.

## Working rules

- Keep the investigation focused on the product, public distribution and technical artefacts—not private individuals.
- Prefer public, passive and non-executing methods.
- Do not execute unknown software, disable protections, bypass access controls or conduct intrusive scanning.
- Attribute every observation to its source and distinguish maintainer work from third-party reporting and independent reproduction.
- Record uncertainty explicitly. An unanswered question is not evidence of wrongdoing.
- Respect copyright, privacy, website terms and applicable law when preserving sources or research artefacts.

## Evidence status key

| Status | Meaning |
|---|---|
| Not started | No documented work toward the question yet. |
| In progress | Work is documented, but completion criteria are not met. |
| Awaiting source | Progress depends on an unavailable or unverified source. |
| Blocked | A material legal, safety, privacy or technical limitation prevents further work. |
| Resolved | Completion criteria are met and supporting evidence is recorded. |
| Unresolvable | Available lawful evidence cannot answer the question; the limitation is documented. |

## Research priorities

| ID | Priority | Question / workstream | Current status | Related records |
|---|---|---|---|---|
| RQ-01 | High | Establish the final destination of the publicly advertised shortened download URL using reliable, lawful, independently verifiable records. | Awaiting source | E-002; S-001; S-004 |
| RQ-02 | High | Independently reproduce the third-party static-analysis observations against the same SHA-256-identified executable, without executing it. | In progress | E-008 |
| RQ-03 | Medium | Establish what can safely be determined about reported packaged resources through non-executing inspection and attributable source material. | In progress | E-008 |
| RQ-04 | Medium | Locate the originating report for the supplied DNS/TLS observations and assess whether the observations can be independently corroborated with context. | Awaiting source | E-008 |
| RQ-05 | High | Determine whether reliable, safely obtained evidence can clarify application behaviour without running unknown software. | Unresolved | E-008 |
| RQ-06 | Medium | Locate authoritative licensing or explicit permission covering redistribution of the game, executable or associated assets. | Awaiting source | S-001; S-003 |

Statuses describe the state of this repository's documented work, not the safety or intent of the product.

## Evidence traceability

Use the following existing records as the starting map. Update the evidence register when new observations are collected; do not create an evidence ID merely to make a table look complete.

| Topic | Current evidence | What it supports | What it does not establish |
|---|---|---|---|
| Public project description | E-001 / S-001 | What the public profile states | Independent ownership or accuracy of every claim |
| Advertised shortened URL | E-002 / S-004 | That the URL was publicly advertised | Its final destination or safety |
| Website reputation | E-003, E-004 / S-002, S-003 | Third-party domain/reputation observations | Malicious activity, intent or verified project ownership |
| Original archive inspection | E-007 | Maintainer-recorded archive identity and read results | Independent reproduction, software safety or authenticity |
| Earlier archive observations | E-005, E-006 | Historical maintainer-reported observations | Current verified results; see the clarifications in the evidence register |
| Executable identity and third-party examination | E-008 | Hash match and attributed third-party observations | A definitive malware verdict or independently reproduced full analysis |
| Runtime behaviour | No conclusive evidence currently recorded | Nothing conclusive | Whether the application is safe or unsafe |
| Redistribution permission | No verified permission currently recorded | Nothing conclusive | Whether redistribution is authorised |

## Source preservation standard

For each retained public source or research artefact, record as applicable:

1. Stable source URL and the original URL before redirects.
2. Collection date and time in UTC, if actually available; state when a timestamp or timezone is unknown.
3. Source type and whether it is first-party, third-party or maintainer-generated.
4. Exact observation or a concise, faithful description, with relevant context.
5. Capture method and tool/version.
6. SHA-256 for a lawfully retained local capture or generated artefact, where useful.
7. Evidence ID and related source ID.
8. Limitations, missing context, changes over time and any access restrictions.

Preserve only material that may lawfully and responsibly be retained. Do not publish private information, credentials, private communications, copyrighted game files or complete third-party reports without permission. A hash proves the identity of the bytes hashed; it does not prove that a source is authentic or that its claims are true. Do not claim that a source was archived or independently verified unless that action actually occurred.

## Independent reproduction standard

A finding may be described as independently reproduced only when a reviewer who is independent of the original observation:

- has access to the same identified source or artefact;
- records the relevant hash or stable source reference;
- documents their own method, tool/version and collection time;
- reports the result and any differences;
- records limitations and avoids relying solely on the original researcher's conclusion.

A matching hash confirms that two parties examined the same byte sequence; it does not independently reproduce the analysis of that file.

## Completion criteria

A research question can be marked **Resolved** only when:

- the question has a clearly documented answer supported by relevant evidence IDs;
- source provenance and collection details are recorded where available;
- the evidence status and limitations are explicit;
- conflicting observations and alternative explanations are addressed;
- related README, evidence, source and timeline records are updated consistently.

Mark a question **Unresolvable** instead when the necessary information cannot be obtained through lawful, safe and proportionate means. Explain why, and retain the uncertainty.

## Update history

| Date | Change |
|---|---|
| 2026-12-12 | Initial roadmap created from the six open research questions and existing evidence/source registers. |
