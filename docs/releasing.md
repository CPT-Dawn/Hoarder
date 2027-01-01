# Releasing

Releases [go out by themselves](#when-a-release-goes-out) through `.github/workflows/release.yml`. Pushing a version tag by hand starts the same workflow. Nothing else in the repository publishes anything. Hoarder ships through the AUR and the GitHub release only: no crate goes to crates.io (every crate has `publish = false`), and third parties depend on `hoarder-ipc` by git, pinned to a release tag (`tag = "v1.0.0"`).

| Tag pushed by hand | What happens |
|---|---|
| `v1.0.0` | Release notes (git-cliff), source and binary tarballs, AUR packages built and namcap'd, GitHub release. |
| `v1.0.0-rc.1` (also `-alpha.N`, `-beta.N`) | The same, marked as a pre-release on GitHub. The AUR is left alone. |
| `v1.0.0-dryrun.1` | A dry run of `1.0.0`. Everything is built and checked. Nothing is published. The outputs stay as workflow artifacts. |

The tag's version must equal `version` in `Cargo.toml`, or the `plan` job stops the run.

## When a release goes out

Releases go out by themselves. [`security-release.yml`](../.github/workflows/security-release.yml) runs after every audit of `main`, daily at least, and releases the first of these that applies:

| What | When | What is in it |
| --- | --- | --- |
| The last release has a known vulnerability, and `main` has the fix | The same day | The last release with only the vulnerable crates updated |
| The last release is tagged, but GitHub or the AUR doesn't have it | In the next run | The same commit again |
| `main` has a version that isn't tagged | At once. The owner merged the release pull request | `main` as it is |
| Something else that ships has changed | Once the last release is a week old | All of `main` |

Ordinary changes wait for a week so that AUR users get one update with all of them instead of one per merge. Changes to CI, docs, tests and dev-dependencies never cause a release. `UNSHIPPED` in [`release_config.sh`](../.github/scripts/release_config.sh) lists those paths.

Every release goes through the same steps, one release at a time:

1. The release is one commit with the new version and its [CHANGELOG.md](../CHANGELOG.md) section. git-cliff writes the section from the commits.
2. That exact commit has to pass the tests and the budgets, and its packages have to install and start on a clean Arch system. If one of these fails, nothing is published and an issue asks for the owner. The next daily run tries again.
3. Then [`release.yml`](../.github/workflows/release.yml) tags the commit, publishes the tarballs with a build attestation, and updates the [AUR packages](#aur-publishing).
4. [`bring_back.sh`](../.github/scripts/bring_back.sh) merges the tag into `main`.

When a run dies between two of these steps, the next one picks up there.

The version follows the commits since the last release: a breaking change (`feat!:` or a `BREAKING CHANGE:` footer) makes it a major one, a `feat:` a minor one, anything else a patch. Another version of the [wire protocol](ipc.md#compatibility) is a breaking change too, whatever the commit says.

### The release pull request

[`release-pr.yml`](../.github/workflows/release-pr.yml) keeps a pull request open that shows the next ordinary release. Nobody has to merge it. Merging it releases that version the same day. If a security release or an undo takes that version number first, the pull request is opened again with the next one.

A major version goes out only that way. An issue assigned to the owner links the pull request, and merging it is the whole approval. Until then security fixes still go out, and everything else waits.

### Security fixes

Only RustSec vulnerabilities in crates the packages contain count, and `deny.toml` can ignore one with a reason. The release takes the last one, changes those crates in `Cargo.lock` to what `main` uses, and bumps the patch version. The commit also takes `main`'s workflow files, because GitHub won't let a workflow push older ones. When the fix needs more than `Cargo.lock`, all of `main` is released that day instead. Each crate that can be fixed is, whatever the others need, and the release notes name what stays open.

### When it stops

An issue named "A release needs you" says why and what to do, and closes once the last release is on GitHub and in the AUR. It opens when a release fails, after three automatic releases in a week, when `main`'s dependencies have a vulnerability the last release doesn't, or when someone changed the release pull request by hand.

```sh
gh workflow disable security-release.yml                     # stop every automatic release (enable turns it back on)
gh workflow run security-release.yml -f undo=v1.0.7          # ship that version again as the newest
gh workflow run security-release.yml -f now=true             # release main without waiting for the week to end
gh workflow run security-release.yml -f now=true -f dry_run=true   # build, test and install it, publish nothing
```

When an undo fails before it has published anything, an issue named "An undo needs you" says so. Nothing tries an undo again by itself and nothing closes that issue, so run the command again and close it.

An undo also pauses automatic releases, security fixes included, until the release pull request is merged after it. Revert or pin what was bad on `main` before that.

### By hand

Disable `security-release.yml` first, or it releases the new version as soon as `main` has it. Then bump `version` under `[workspace.package]` in `Cargo.toml`, run `cargo check --workspace` and `git cliff --tag vX.Y.Z -o CHANGELOG.md`, and commit `chore(release): vX.Y.Z`. When CI is green:

```sh
git tag -s vX.Y.Z -m "Hoarder X.Y.Z"
git push origin vX.Y.Z
```

The tag starts `release.yml`. Enable `security-release.yml` again once the release is out.

## What the pipeline builds

| Job | Output |
|---|---|
| `notes` | `RELEASE_NOTES.md`, from `cliff.toml`. It covers the commits since the last release tag; dry-run tags never count as one. |
| `source` | `hoarder-VERSION.tar.gz`, a `git archive` of the tag. The `hoarder` AUR package builds from it. Its checksum is stable, unlike GitHub's on-the-fly archives. |
| `build` | `hoarder-VERSION-{x86_64,aarch64}-unknown-linux-gnu.tar.gz`, one per architecture, each built natively. They hold the stripped `dist`-profile binary, man pages, completions, the systemd user unit, the default config, LICENSE and README (`packaging/dist.sh`), plus a `.sha256` each. |
| `aur` | Runs in a fresh `archlinux` container. It renders the four AUR packages for this version (`packaging/aur/render.sh`), then builds `hoarder`, `hoarder-bin`, `hoarder-git` (from the tag) and `hoarder-wl-compat` as an unprivileged user, and runs namcap on each (`packaging/aur/check.sh`). It also installs `hoarder-bin` and the shims, then `hoarder`, and uses each on a headless Sway (`.github/scripts/start_installed.sh`). Its output is `hoarder-VERSION-aur.tar.gz`, one directory per AUR repository with its PKGBUILD and `.SRCINFO`. |
| `github` | Creates the GitHub release with the notes, every tarball, the `.sha256` files and `SHA256SUMS`. |
| `aur-publish` | Stable releases only, after `github`. Calls `aur-publish.yml`, which pushes all four AUR packages from the release's `hoarder-VERSION-aur.tar.gz`. |

## AUR publishing

`.github/workflows/aur-publish.yml` pushes `hoarder`, `hoarder-bin`, `hoarder-git` and `hoarder-wl-compat`, one matrix job each (`fail-fast: false`). Each job clones the AUR repository, replaces its files with the rendered package, commits `<pkg>: update to <pkgver>-<pkgrel>` as `github-actions[bot]` and pushes `master` only if something changed.

- **Key.** `AUR_SSH_PRIVATE_KEY` comes from the shared 1Password item `aur-ci`, mapped in `.op/github.env`. The owner sets it with `dots secrets sync`. Without it the jobs fail at "Configure SSH for the AUR".
- **Re-run for a tag** (the GitHub release must exist):
  ```sh
  gh workflow run aur-publish.yml -f tag=v1.0.4              # add -f dry_run=true to commit without pushing
  ```
- **Names that aren't ours.** An existing repository that `ssh aur@aur.archlinux.org list-repos` doesn't list is skipped with a warning. A deleted package needs `ssh aur@aur.archlinux.org restore <pkg>`, which brings it back as an orphan, then `ssh aur@aur.archlinux.org adopt <pkg>`, which files a request that a Package Maintainer must grant. After that, re-run the workflow for the current tag and add the package to `AUR_PACKAGES` in `.github/scripts/release_config.sh`, so that a release counts as out only once the package has it. `hoarder` was restored and its adoption requested on 2026-12-29.

## Building by hand

```sh
cargo build --profile dist --locked -p hoarder
packaging/dist.sh target/dist/hoarder 1.0.0 x86_64-unknown-linux-gnu out/
git archive --format=tar --prefix=hoarder-1.0.0/ HEAD | gzip -9n > out/hoarder-1.0.0.tar.gz
cp out/hoarder-1.0.0-x86_64-unknown-linux-gnu.tar.gz out/hoarder-1.0.0-aarch64-unknown-linux-gnu.tar.gz  # stand-in, render only
packaging/aur/render.sh 1.0.0 out/ aur/
packaging/aur/check.sh aur/ out/ pkgs/ hoarder hoarder-bin hoarder-wl-compat   # builds, never installs
git cliff --unreleased --tag v1.0.0 --strip header                              # the notes
```

`check.sh` builds with `makepkg --cleanbuild` in a temporary directory, from the local tarballs, so nothing is downloaded and nothing is installed. Without a hoarder package installed it skips namcap's symlink rule for the shims. CI installs `hoarder-bin` first, so there the rule runs.

## One-time setup (before the first release)

1. **AUR account.** It needs an SSH key (<https://aur.archlinux.org/account>), also stored as the `aur-ci` 1Password item that CI uses (see AUR publishing). `ssh aur@aur.archlinux.org list-repos` lists what the account owns. `hoarder-bin`, `hoarder-git` and `hoarder-wl-compat` were created by the 1.0.0 push. `hoarder` belonged to the bookmark manager hoarder-app/hoarder, since renamed Karakeep, until its old package was merged into `karakeep`. Its adoption request was filed on 2026-12-29.

## Cutting v1.0.0

1. On `integration/v1.0`, bump the version. Change `version = "0.1.0"` to `"1.0.0"` in `[workspace.package]`. Then refresh the lockfile and write the changelog:
   ```sh
   cargo check --workspace          # updates Cargo.lock
   git cliff --tag v1.0.0 -o CHANGELOG.md
   git commit -am "chore(release): v1.0.0"
   ```
2. Merge `integration/v1.0` into `main` once CI (including `budgets`) is green.
3. Dry run from `main`:
   ```sh
   git tag -s v1.0.0-dryrun.1 -m "Hoarder 1.0.0 dry run" && git push origin v1.0.0-dryrun.1
   gh run watch   # the Release workflow
   ```
   Download the `aur` and `binary-*` artifacts and check them. Then delete the tag: `git push --delete origin v1.0.0-dryrun.1 && git tag -d v1.0.0-dryrun.1`.
4. Run the manual pass in [`release-checklist.md`](release-checklist.md) on real hardware. Every row passes or has an issue judged not to block.
5. Release:
   ```sh
   git tag -s v1.0.0 -m "Hoarder 1.0.0" && git push origin v1.0.0
   ```
6. Attach the filled-in checklist to the release: `gh release upload v1.0.0 checklist-v1.0.0.md`.
7. CI pushes the AUR packages once the release exists (`aur-publish`). Check its run. Fallback, by hand from the release's `hoarder-1.0.0-aur.tar.gz`:
   ```sh
   gh release download v1.0.0 --pattern 'hoarder-1.0.0-aur.tar.gz'
   mkdir aur && tar -xzf hoarder-1.0.0-aur.tar.gz -C aur
   for pkg in hoarder hoarder-bin hoarder-git hoarder-wl-compat; do
     git clone "ssh://aur@aur.archlinux.org/$pkg.git" "aur-$pkg"
     cp -r "aur/$pkg/." "aur-$pkg/"
     git -C "aur-$pkg" add -A && git -C "aur-$pkg" commit -m "Update to 1.0.0"
     git -C "aur-$pkg" push
   done
   ```

**If a run fails halfway:** nothing is published before the `github` job, so rerunning the failed jobs retries. If `github` itself failed after creating the release, delete the release (`gh release delete v1.0.0`, keeping the tag) and rerun it. If only `aur-publish` failed, re-run it for the tag (see AUR publishing). An automatic release needs none of this: the next run picks up where it stopped.
