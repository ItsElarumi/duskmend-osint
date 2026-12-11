# Local Archive Inspection

## Maintainer-reported results

The maintainer previously ran read-only archive inspection tools against a file named `duskmend-early-access-windows.zip`.

Reported results:

- 146 archive entries.
- Approximately 199.77 MB uncompressed content.
- One apparent Unity game executable.
- One `UnityPlayer.dll`.
- Unity-related `*_Data`, Managed, Plugins, and Resources paths present.
- The archive inspector reported that all entries could be read without an integrity error.
- The distribution-layout checker reported no path warnings.

## Evidence status

These are **maintainer-provided observations**, not independent findings. The archive itself and a raw machine-readable report have not yet been committed. No cryptographic digest for the original archive is recorded here.

## What these checks do and do not establish

A successful ZIP read-through supports that the archive entries were readable by that tool at that time. A Unity-like directory structure supports the interpretation that the archive is packaged as a Unity Windows build.

These checks do **not** establish:
- that the game launches or works correctly;
- that files are free of malware or unwanted behaviour;
- that the download came from the genuine developer;
- that the developer has authorized redistribution;
- that the binary is signed or trustworthy.

## Next reproducibility requirements

Before upgrading these observations:
1. Record the exact archive filename, file size, SHA-256, and acquisition date.
2. Record the inspector name/version and operating system.
3. Export the complete raw inspection report.
4. Preserve the original archive unchanged.
5. Do not execute the binary as part of passive archive inspection.
6. Do not publish copyrighted binaries or game assets in this repository.
