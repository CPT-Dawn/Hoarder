# shellcheck shell=bash disable=SC2034
# What is particular to Hoarder in an automatic or prepared release.
# Sourced by release_lib.sh.

APP=Hoarder
SHIPPED_CRATE=crates/hoarder/Cargo.toml
BUILD_WORKFLOW=release.yml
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

sign_steps() { # VERSION
  echo "git fetch origin"
  echo "git tag -s v$1 -m \"Hoarder $1\" origin/main"
  echo "git push origin v$1"
}
