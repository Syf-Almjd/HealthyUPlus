# Contributing to HealthyU+

Thanks for your interest. This is a small Flutter prototype, so the process is short.

## Setup

1. Install **Flutter 3.7.x (Dart 2.19)**. CI uses Flutter 3.7.12. Newer Flutter versions do not compile the current code (see the README's known issues).
2. Clone and fetch dependencies:
   ```bash
   git clone https://github.com/Syf-Almjd/HealthyUPlus.git
   cd HealthyUPlus
   flutter pub get
   ```
3. To run the app, add your own Firebase config files (`android/app/google-services.json`, `ios/Runner/GoogleService-Info.plist`). **Never commit them.** The tests do not need Firebase.

## Branch naming

Branch from `master` and use a prefix:

| Prefix | Use for |
|---|---|
| `feat/` | New features, e.g. `feat/food-search` |
| `fix/` | Bug fixes, e.g. `fix/bmi-empty-input` |
| `docs/` | Documentation only |
| `test/` | Adding or improving tests |
| `chore/` | Tooling, CI, dependency updates |

## Before opening a pull request

Run these locally. Both run in CI as well.

```bash
flutter analyze --no-fatal-infos --no-fatal-warnings
flutter test
```

Please do not add new analyzer warnings in files you touch. Run `dart format` on changed files.

## Pull request checklist

- [ ] The PR does one thing and the description explains why
- [ ] `flutter analyze` shows no new errors or warnings
- [ ] `flutter test` passes
- [ ] Tests are added or updated for changed logic (for example the BMI calculation)
- [ ] No secrets or Firebase config files are committed
- [ ] The README is updated if behaviour, setup or known issues changed

## Reporting bugs and requesting features

Use the issue templates under **Issues → New issue**. For bugs, please include your Flutter version (`flutter --version`), platform and steps to reproduce.
