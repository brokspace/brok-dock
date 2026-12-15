# Changelog

All notable changes to this project are documented in this file.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project adheres to
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.1] - 2026-12-15

### Changed

- License: now MIT only (a single `LICENSE` file, `license = "MIT"` in `shard.json` and `license: MIT` in each skill); release v0.1.0 remains available under MIT OR Apache-2.0 ([#9](https://github.com/brokspace/brok-dock/issues/9)).
- The pull request template asks for `Closes #<issue-number>` and for an approved issue (`ready-for-agent`, `ready-for-human`, `help wanted` or `good first issue`) within [SCOPE.md](https://github.com/brokspace/brok/blob/main/SCOPE.md); see [Pull requests start with an issue](https://github.com/brokspace/.github/blob/main/CONTRIBUTING.md#pull-requests-start-with-an-issue).
- CI: the `Issue first` check (`issue / check`, not required) and its report. A pull request from a fork without a linked, approved issue fails the check, gets the `needs-issue` label and one comment; bots, release automation and maintainers are not checked ([brokspace/.github#41](https://github.com/brokspace/.github/issues/41)).
- Code owners: `.github/CODEOWNERS` now lists the `@brokspace/maintainers` team next to `@paulowdev`, with explicit rules for the sensitive paths. Advisory only: no ruleset requires code owner review ([brokspace/brok-dock#7](https://github.com/brokspace/brok-dock/issues/7)).

## [0.1.0] - 2026-12-02

### Added

- `/dock-detect` (read only infrastructure map per member) and `/dock-up` (generate and start one repository's stack, after asking) on top of dock-local.
