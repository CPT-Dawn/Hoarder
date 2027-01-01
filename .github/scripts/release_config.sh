# shellcheck shell=bash disable=SC2034
# What is particular to Hoarder in an automatic or prepared release.
# Sourced by release_lib.sh.

APP=Hoarder
SHIPPED_CRATE=crates/hoarder/Cargo.toml
BUILD_WORKFLOW=release.yml
RELEASE_DOCS=docs/releasing.md
# The AUR packages that a release has to reach. hoarder-git is pushed with them,
# but follows main. hoarder is an orphan whose adoption is pending, so no release
# reaches it. Add it here once this account maintains it (docs/releasing.md).
AUR_PACKAGES=(hoarder-bin hoarder-wl-compat)
VERSIONED_DOCS=(README.md docs/agent-setup.md docs/installation.md)
# Changes to these never reach a package.
UNSHIPPED=(.github docs assets scripts '*.md' 'crates/*/tests' crates/hoarder-e2e deny.toml cliff.toml)
KEEP_UNRELEASED=no

release_subject() { echo "chore(release): v$1"; }

# git-cliff writes both kinds of section from the commits since the last tag.
automatic_section() { # VERSION FIXES
  git cliff --unreleased --tag "v$1" --strip header | changelog_section /dev/stdin "$1"
}
prepared_section() { automatic_section "$1"; } # VERSION UNRELEASED UPDATES
link_changelog() { :; } # each heading links to its release

# What makes a release a major one besides a breaking commit: returns 0 for yes
# and 1 for no, and anything else stops the release. BASE is the last release,
# HEAD is main. Here it is another wire protocol version: docs/ipc.md bumps it
# only for a breaking change, and other programs speak it.
also_major() { # BASE
  local file=crates/hoarder-ipc/src/lib.rs line='^pub const (PROTOCOL|SUPPORTED): ' old new
  old=$(git show "$1:$file" | grep -E "$line") || return 2
  new=$(git show "HEAD:$file" | grep -E "$line") || return 2
  [ "$old" != "$new" ]
}
