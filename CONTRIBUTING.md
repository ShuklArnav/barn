# Contributing

Barn follows the Unix rules of clarity, silence and repair from Eric S. Raymond's
*The Art of Unix Programming*, the self-documenting code of Robert C. Martin's
*Clean Code*, and Rob Pike's Go proverb *clear is better than clever*.

## Code

- **No comments.** If code needs one, rename or extract until it does not.
  Reasons the code cannot show belong in the documentation.
- **Names** are full words. Functions are verbs (`load_project`), booleans read as
  questions (`is_released`).
- **Functions** do one thing, stay short (about 40 lines) and nest at most three levels.
- **Data** lives in structs, never encoded in strings.
- **Modules** hold one concept each.
- **Format**: 4 spaces, lines up to 120 characters.

## Behaviour

- **Output** states facts. Nothing is printed when nothing surprising happened.
- **Errors** protect barn's own integrity: checksums, immutable releases, versions
  that cannot be resolved. Anything about the user's code is a warning.

## Tests

- `test/run.sh` builds barn, runs every scenario and compares the output with
  `test/expected.txt`. It passes before every commit.
- Every change in behaviour comes with a scenario. `test/run.sh --update` rewrites
  the expected output; review the diff before committing it.

CI runs the suite on Linux and Windows with both supported Goose versions.
Documentation-only changes skip CI. New pushes cancel superseded runs on the
same pull request or on `main`.

The pull request run name records the merge commit GitHub tested. On a merge to
`main`, CI reuses a passing run from this repository only if that commit's Git
tree matches the new tree on `main`. A missing result or a different tree runs
the full suite.

## Commits

- [Conventional Commits](https://www.conventionalcommits.org): `feat:`, `fix:`,
  `refactor:`, `test:`, `docs:`, `chore:`. One concern per commit.
- No personal names, emails or machine paths in any file.

## Versions

Barn is versioned with [SemVer](https://semver.org), and changes are recorded in
`CHANGELOG.md` as [Keep a Changelog](https://keepachangelog.com) describes.

## Releases

A release is a tag `vX.Y.Z` on `main`. Pushing it runs `.github/workflows/release.yml`.
The workflow runs the suite unless CI already passed on `main` for the tagged commit.
It builds barn for Linux, macOS and Windows and publishes a GitHub release with the
archives, their `SHA256SUMS` and the version's changelog section as notes.

1. Set `VERSION` in `barn.goose` to the new version.
2. Rename `## [Unreleased]` in `CHANGELOG.md` to `## [X.Y.Z] - YYYY-MM-DD` and open a new
   empty `## [Unreleased]` above it.
3. Merge both changes as `chore: release X.Y.Z`, then tag and push from `main`:

   ```sh
   git tag vX.Y.Z
   git push origin vX.Y.Z
   ```

The workflow stops without publishing when the tag differs from `VERSION` or the
changelog has no section for the version. Each archive carries Goose's license as
`LICENSE-GOOSE`, because the executable includes the Goose runtime.

Temporary build artifacts expire after one day. If publishing failed and the
artifacts have expired, rerun all jobs to rebuild them. Published release assets
are unaffected.
