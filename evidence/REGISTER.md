# Evidence Register

Access/review date for this initial register: **2026-12-11 (UTC)**.

| ID | Source | Type | Recorded observation | Status | Limitations |
|---|---|---|---|---|---|
| E-001 | https://x.com/duskmend | Public project profile | Public profile text describes *Duskmend* as a hand-drawn metroidvania and advertises free Windows Early Access. | Supported | A profile's self-description does not independently verify ownership of other linked domains or the safety of a download. |
| E-002 | https://t.co/hmQn2rdpcM | Advertised shortened URL | The profile's public posts advertise this shortened URL as a download route. | Unverified | Final redirect destination was not resolved during initial review. Do not treat the short URL as a verified download. |
| E-003 | https://duskmend.com | Website/domain | The domain is referenced in a third-party reputation report associated with the project. | Supported | Domain ownership/control and current content require further independent confirmation. |
| E-004 | https://gridinsoft.com/online-virus-scanner/url/duskmend.com | Third-party reputation report | A report dated 2026-12-05 describes the site as unsettled/uncertain, notes recent registration and limited independent reputation data, and advises caution. | Supported | Reputation scores are automated/third-party signals, not proof of malware or intent. |
| E-005 | Maintainer-provided local inspection output | Local archive observation | Maintainer reported 146 archive entries, approximately 199.77 MB uncompressed, and successful read-through of archive entries. | Unverified | Original archive, exact hash, tool version, and raw output are not included in this repository; this is not independently reproducible yet. |
| E-006 | Maintainer-provided distribution checker output | Local archive observation | Maintainer reported Unity-related layout indicators (executable, UnityPlayer.dll, *_Data, Managed, Plugins, Resources) and no path warnings. | Unverified | Structure checks do not prove the program launches, is benign, or may legally be redistributed. |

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
