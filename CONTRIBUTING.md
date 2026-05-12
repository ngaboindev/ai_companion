# Contributing to ai_companion

Thanks for your interest in improving `ai_companion`. This document covers
everything you need to know to land a PR.

## Development setup

```sh
git clone https://github.com/ngaboindev/ai_companion.git
cd ai_companion
flutter pub get
```

Run the example app:

```sh
cd example
flutter pub get
flutter run
```

## Branching model

We use trunk-based development. Branch off `main`, open a pull request back
into `main`. Long-lived feature branches are discouraged — keep PRs small and
focused.

## Commit messages

We follow [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>(<optional scope>): <short summary>
```

Common types: `feat`, `fix`, `refactor`, `docs`, `test`, `chore`, `build`,
`ci`. PR titles must follow this format too — they drive the
auto-generated changelog via release-please.

Examples:

- `feat(chat): add streaming response widget`
- `fix(provider): handle 429 retries with exponential backoff`
- `docs: clarify API key configuration`

## Tests

- New features need tests.
- Bug fixes need a regression test that fails before the fix.
- Run the suite locally before opening a PR: `flutter test`.

## Formatting & analysis

Before pushing:

```sh
dart format .
flutter analyze --fatal-infos
```

CI runs both with `--set-exit-if-changed` and will fail on any issue.

## Pull request checklist

- [ ] Tests added or updated
- [ ] `dart format .` produces no changes
- [ ] `flutter analyze --fatal-infos` is clean
- [ ] Public API changes have dartdoc comments
- [ ] PR title follows Conventional Commits

## Code of Conduct

By participating you agree to the [Code of Conduct](CODE_OF_CONDUCT.md).
