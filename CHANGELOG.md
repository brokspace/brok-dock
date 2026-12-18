# Changelog

All notable changes to this project are documented in this file.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project adheres to
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed

- CI pins brokspace/brok-shard-check to its first release, v0.2.0 (`bd8575d`), instead of a staging commit (brokspace/brok-shard-check#16).

## [0.1.2] - 2026-12-17

### Added

- The release workflow (`.github/workflows/release.yml`, on a `v*` tag) builds `brok-dock-<version>.tar.gz`, the tagged tree with the prefix `brok-dock/`, attaches it to the release and gives it a GitHub artifact attestation (SLSA build provenance, signed keyless through Sigstore, `actions/attest-build-provenance` pinned by SHA). The Shard Hub verifies it for the signature and provenance of the version. Check it with `gh attestation verify <asset> -R brokspace/brok-dock` ([#15](https://github.com/brokspace/brok-dock/issues/15)).
- `Hub evidence` workflow (`.github/workflows/hub-evidence.yml`, run by hand on the release tag after the version is published): calls the trusted checker workflow of [brok-shard-check](https://github.com/brokspace/brok-shard-check), which checks the version and records the result on the Hub (Hub Policy Passed).

### Changed

- Release assets are built by the workflow instead of by hand.

## [0.1.1] - 2026-12-15

### Changed

- License: now MIT only (a single `LICENSE` file, `license = "MIT"` in `shard.json` and `license: MIT` in each skill); release v0.1.0 remains available under MIT OR Apache-2.0 ([#9](https://github.com/brokspace/brok-dock/issues/9)).
- The pull request template asks for `Closes #<issue-number>` and for an approved issue (`ready-for-agent`, `ready-for-human`, `help wanted` or `good first issue`) within [SCOPE.md](https://github.com/brokspace/brok/blob/main/SCOPE.md); see [Pull requests start with an issue](https://github.com/brokspace/.github/blob/main/CONTRIBUTING.md#pull-requests-start-with-an-issue).
- CI: the `Issue first` check (`issue / check`, not required) and its report. A pull request from a fork without a linked, approved issue fails the check, gets the `needs-issue` label and one comment; bots, release automation and maintainers are not checked ([brokspace/.github#41](https://github.com/brokspace/.github/issues/41)).
- Code owners: `.github/CODEOWNERS` now lists the `@brokspace/maintainers` team next to `@paulowdev`, with explicit rules for the sensitive paths. Advisory only: no ruleset requires code owner review ([brokspace/brok-dock#7](https://github.com/brokspace/brok-dock/issues/7)).

## [0.1.0] - 2026-12-02

### Added

- `/dock-detect` (read only infrastructure map per member) and `/dock-up` (generate and start one repository's stack, after asking) on top of dock-local.
