# ai_companion

> AI companion for Flutter apps. Drop-in chat, type-safe actions,
> multi-provider support, and zero-config backend deploy.

[![pub version](https://img.shields.io/pub/v/ai_companion.svg)](https://pub.dev/packages/ai_companion)
[![CI](https://github.com/ngaboindev/ai_companion/actions/workflows/ci.yml/badge.svg)](https://github.com/ngaboindev/ai_companion/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

## Features

- **Drop-in chat** — embed a fully-styled chat experience with a single widget.
- **Type-safe actions** — model your assistant's capabilities as Dart types,
  not stringly-typed tool schemas.
- **Multi-provider** — OpenAI, Anthropic, Google, and pluggable custom
  providers behind one interface.
- **Zero-config backend deploy** — ship a ready-to-host server template so
  API keys never live in the client app.

## Getting started

Add `ai_companion` to your app's `pubspec.yaml`:

```yaml
dependencies:
  ai_companion: ^0.1.0
```

Then run:

```sh
flutter pub get
```

## Usage

```dart
import 'package:ai_companion/ai_companion.dart';

// Coming soon — the public API is being finalized.
//
// Widget build(BuildContext context) {
//   return AiCompanion(
//     // ...configuration here
//   );
// }
```

See the [`example/`](example) app for a runnable starting point.

## Configuration

> **TODO:** add documentation

## Additional information

- **Issues & feature requests:** [GitHub Issues](https://github.com/ngaboindev/ai_companion/issues)
- **Contributing:** see [CONTRIBUTING.md](CONTRIBUTING.md)
- **Code of Conduct:** see [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)
- **Changelog:** see [CHANGELOG.md](CHANGELOG.md)

## License

[MIT](LICENSE) © 2026 ngaboindev
