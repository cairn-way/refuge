# Security policy

Refuge keeps a personal mental health journal on the device, so a flaw that exposes it matters even when it looks minor.

## Reporting a vulnerability

Please do not open a public issue. Report it privately from the [Security tab](https://github.com/cairn-way/refuge/security/advisories/new) of this repository. Only the maintainers can read it.

Useful details: the platform and version, the steps to reproduce, and what an attacker can read or change.

## What is in scope

- The encrypted database and the way its key is stored on each platform.
- Backup files: their encryption and the password check on restore.
- The web version on GitHub Pages. It is meant for trying the app, and its database is not encrypted on purpose.
- The release builds and the workflows that produce them.

## Supported versions

Only the latest release gets fixes.
