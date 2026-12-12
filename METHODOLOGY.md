# Methodology

## Principles

1. **Public sources only.** Use material intentionally made public by its publisher.
2. **Minimize personal data.** Investigate the product and distribution chain, not private individuals.
3. **Passive collection first.** Prefer public pages, published records, and local file metadata.
4. **Reproducibility.** Record URL, collection time (UTC), tool/version, and exact observation.
5. **Separate facts from interpretation.** Label confidence and explain limitations. Distinguish maintainer-generated observations from independent reproduction.
6. **No unsupported accusations.** A reputation warning is a lead, not a malware verdict.
7. **Respect rights.** Do not redistribute binaries, assets, or other copyrighted material without permission.

## Collection record template

- Evidence ID:
- Collection timestamp (UTC):
- Source URL:
- Source type:
- Exact observation:
- Capture/tool version:
- SHA-256 (if a local file is lawfully available):
- Confidence:
- Limitations:
- Follow-up required:

## Safe technical handling

- Prefer metadata and hashes over executing unknown files.
- Do not disable security protections.
- Do not run downloaded executables on a normal workstation as an investigative shortcut.
- Do not upload private or copyrighted files to public scanning services.
- Do not perform intrusive scans or attempt to bypass access controls.

## Corrections

Open an issue with the evidence ID, source URL, collection date, and correction rationale. Do not post personal data or unredacted secrets.

## Evidence traceability

- Give each distinct observation a stable evidence ID in `evidence/REGISTER.md`.
- Link significant README claims to the evidence IDs and source IDs that support them.
- Keep source records separate from evidence records: a source is where information came from; an evidence entry is the specific observation made from it.
- Do not invent IDs for gaps. Use an explicit unknown or no-evidence note where no supporting record exists.
- Update the evidence register, source register and timeline together when a material finding changes.

## Source preservation

For lawfully retained public-source captures or generated research artefacts, record the original URL, collection date/time (UTC where known), source type, capture method/tool version, relevant context, and SHA-256 where useful. Record redirects separately. State when timestamps, timezones or provenance are unavailable.

Do not publish private information, credentials, private communications or copyrighted game files. Do not claim a source was archived or captured unless that actually happened. A hash identifies bytes; it does not prove source authenticity or claim accuracy.

## Independent reproduction

Describe a result as independently reproduced only when an independent reviewer repeats the relevant procedure against the same identified source or artefact and records their own method, tool/version, collection time, result and limitations. A matching hash confirms sample identity only; it does not reproduce another person's analysis.

## Research question tracking

Track open questions in [`RESEARCH-ROADMAP.md`](RESEARCH-ROADMAP.md). Each question should identify its priority, status, related evidence/source IDs, evidence needed and completion criteria. Mark a question resolved only when the answer and its limitations are supported by documented evidence. If it cannot be answered safely or lawfully, document the blocker or mark it unresolvable rather than speculating.
