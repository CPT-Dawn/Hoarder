# Security policy

Hoarder reads everything you copy and keeps History on disk, so a flaw that leaks Clips, Concealed copies or the History key matters. Thank you for reporting one privately.

## Supported versions

Only the latest release gets fixes. Upgrade before reporting.

## Reporting a vulnerability

Email **ping@cptdawn.dev** with "Hoarder security" in the subject. Include the Hoarder version (`hoarder --version`), your compositor, and the steps that show the problem. Never send real clipboard contents or History.

Please do not open a public issue for a vulnerability. A fix ships as a patch release with credit in the changelog unless you ask otherwise.

## Scope

How Hoarder treats sensitive copies is described in [docs/privacy.md](docs/privacy.md) and [ADR-0006](docs/adr/0006-three-sensitivity-tiers.md). A copy that escapes those rules (a Secret stored, a Concealed Clip written to disk, History readable by another user) is in scope.

## Checking a release

GitHub Actions makes the releases, and no maintainer signs them. What proves that a tarball is ours is GitHub's build attestation: it records the repository, the workflow and the branch that built the file. Check it with the [GitHub CLI](https://cli.github.com/):

```sh
gh attestation verify FILE --repo CPT-Dawn/Hoarder \
  --signer-workflow CPT-Dawn/Hoarder/.github/workflows/release.yml \
  --source-ref refs/heads/main
```

The attestation covers the tarballs on the release page, which the AUR packages are built from.

Versions 1.0.0 to 1.0.7, and any release a maintainer makes by hand, have a signed tag (`git verify-tag vX.Y.Z`). To check the tarballs of 1.0.5 to 1.0.7 or of a release made by hand, use `--source-ref refs/tags/vX.Y.Z`. Older tarballs have no attestation. An automatic release's tag isn't signed, and its message and release notes say so.
