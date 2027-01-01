# Hoarder

## Agent skills

### Issue tracker

Issues live in GitHub Issues on `CPT-Dawn/Hoarder`, managed via the `gh` CLI. See `docs/agents/issue-tracker.md`.

### Triage labels

Default five-role vocabulary: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: one `GLOSSARY.md` and `docs/adr/` at the repo root. See `docs/agents/domain.md`.

## Commands

- Build: `cargo build --release` (packages use `cargo build --profile dist --locked -p hoarder`).
- Test: `PATH=$HOME/.cache/wl-clipboard/usr/bin:$PATH cargo test --all-targets --no-fail-fast`. The e2e suite needs real wl-clipboard as its oracle; this machine has `hoarder-wl-compat` instead, so extract wl-clipboard from the pacman cache once: `mkdir -p ~/.cache/wl-clipboard && bsdtar -xf /var/cache/pacman/pkg/wl-clipboard-*.pkg.tar.zst -C ~/.cache/wl-clipboard usr/bin` (see docs/testing.md).
- One e2e file: `cargo test -p hoarder --test e2e_daemon` (same PATH prefix).
- Lint/format: `cargo clippy --all-targets -- -D warnings`, `cargo fmt --check`.
- Run: `cargo run --release -- shot` (or `daemon`, `picker`, …). Don't stop the user's own `hoarder daemon`; e2e tests run in private headless Sway sessions.
- Release: nothing to do. `security-release.yml` releases security fixes the same day and everything else weekly, and merging the release PR (`release-pr.yml` keeps it current) releases that day. A major version waits for the owner to merge that PR: never merge it for them. Never bump the version on `main` yourself: an untagged version there is released at once. docs/releasing.md has the undo, the dry run and the way to release by hand. A change to `PROTOCOL` or `SUPPORTED` in `hoarder-ipc` makes the next version a major one. CI publishes the AUR packages from the release's `hoarder-X.Y.Z-aur.tar.gz` (`aur-publish.yml`; key from 1Password `aur-ci` via `.op/github.env` + `dots secrets sync`; re-run with `gh workflow run aur-publish.yml -f tag=vX.Y.Z`). A package this account doesn't own is skipped with a warning; a deleted one needs `restore`, then a granted `adopt`, then a line in `AUR_PACKAGES`. The renderer sets hoarder-git's pkgver to `X.Y.Z.r0.g<sha7>` of the tag.

<!-- gantry:begin: gantry init writes this section; edit outside it -->
## Gantry

- Agent-first: agents write, review, land and maintain the code here. The owner decides what the product does and does not read the code, so what no check proves, nobody has checked. A rule that matters is a check whose failure says the fix, and prose holds only what a check can't.
- The next agent starts cold and copies the code it finds. Keep one way to do each thing: a change moves every caller, deletes the path it replaces, and corrects the docs and comments that describe it. Keep an old path only for released builds, saved data or outside users that need it, and say which.
- Tests: take the expected value from the spec, never from what the code returns, and see each new test fail without its change. Loosening, skipping or deleting a check to get to green needs a reason from the spec, in the commit.
- Gate: `cargo fmt --all --check && cargo clippy --workspace --all-targets --locked -- -D warnings && PATH=$HOME/.cache/wl-clipboard/usr/bin:$PATH cargo test --all-targets --no-fail-fast`
- Verify: `cargo fmt --all --check && cargo clippy --workspace --all-targets --locked -- -D warnings && PATH=$HOME/.cache/wl-clipboard/usr/bin:$PATH cargo test --all-targets --no-fail-fast`
- Work is done when the gate passes. The verify is the full run: once, after review, before the push.
- Hooks: Gantry's hooks watch every tool call. A command they refuse says why: do what it says, never work around it.
- Lab: this repo declares no stacks or devices, so it takes no devlab lease.
<!-- gantry:end -->
