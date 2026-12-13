# HealthyU+ (BMI Health Malaysia)

A Flutter mobile app prototype that calculates your Body Mass Index and gives you category-specific health advice and reading links.

[![CI](https://github.com/Syf-Almjd/HealthyUPlus/actions/workflows/ci.yml/badge.svg)](https://github.com/Syf-Almjd/HealthyUPlus/actions/workflows/ci.yml)

> **Status: prototype.** The BMI calculator is the only complete feature. The food list, food details and profile screens are UI mock-ups with placeholder data. The last code change was in December 2022 and the project targets the Dart 2 / Flutter 3.7 toolchain. See [Limitations and known issues](#limitations-and-known-issues).

## The problem

Obesity and overweight are common health concerns in Malaysia (the original project plan cites national survey figures; see [`docs/marketing-plan.md`](docs/marketing-plan.md)). HealthyU+ began as a team project to plan a nutrition and wellness app for Malaysian users. This repository contains the mobile client. In its current state it gives a quick, offline BMI check, puts the result in a category, and points the user to further reading for that category.

## Features

### Implemented

| Feature | Where | Notes |
|---|---|---|
| BMI calculator | `lib/MainPages/BMICalculator.dart` | Height (cm) and weight (kg) input. BMI = weight / height² × 10 000, rounded to 2 decimals. |
| BMI categories with advice | `lib/MainPages/BMICalculator.dart` | Five bands: ≤ 18.5, 18.5–22.9, 22.9–24.9, 24.9–29.9, above 29.9. Each band shows an illustration from `assets/`, a short advice text and three external article links. |
| External reading links | `url_launcher` | Each link opens in the platform browser. |
| Toast messages | `fluttertoast` | Shows the computed BMI and "required" messages. |
| Bottom navigation | `lib/main.dart` | Three tabs: Home, BMI, Profile. |
| Firebase initialisation | `lib/main.dart` | `Firebase.initializeApp()` runs at startup. Each tab tap writes a test document to the Firestore collection `data` (see [Security considerations](#security-considerations)). |

### UI prototypes (placeholder data, no logic)

| Screen | Where | Current behaviour |
|---|---|---|
| Food / calories list (Home tab) | `lib/MainPages/home.dart` | Four hard-coded items named "Name" / "$price" with one network image. The search field and "+" buttons do nothing. |
| Food details | `lib/Pages/detailsPage.dart` | Shows the values passed from the list, plus info cards and a fixed "$52.00" bar. The +/- buttons do nothing. |
| Data entry form | `lib/MainPages/profile.dart` (heart icon on Home) | Name / Age / Salary form. The Firebase Realtime Database write is commented out, so "Insert Data" does nothing. |
| Profile tab | `lib/Pages/healthy.dart` | Shows only the placeholder text "healthy". |

### Planned / experimental (not implemented)

These come from the original project plan in [`docs/marketing-plan.md`](docs/marketing-plan.md). **None of them exist in the code.**

- Personalised meal plans
- Nutrition and food tracking
- Healthy food database with calories and "bowls of rice" equivalents (the details screen layout is a start on this)
- Guidance from dietitians and trainers
- User accounts and profile storage (Firebase Auth and Realtime Database code is commented out)
- Community features, goal tracking and reminders

## Architecture

The app is a single Flutter package with no state-management library. Each screen is a `StatefulWidget` that uses `setState`. Navigation uses a `BottomNavigationBar` in `main.dart` plus `Navigator.push` from the Home screen.

```mermaid
flowchart TD
    main["main.dart<br/>Firebase.initializeApp()"] --> app["MyApp (MaterialApp)"]
    app --> shell["MyStatefulWidget<br/>BottomNavigationBar + setState"]

    shell -->|"tab 0: Home"| home["home.dart<br/>food list (placeholder)"]
    shell -->|"tab 1: BMI"| bmi["BMICalculator.dart<br/>BMI formula + categories"]
    shell -->|"tab 2: Profile"| healthy["healthy.dart<br/>placeholder"]

    home -->|"tap item"| details["detailsPage.dart<br/>food details (placeholder)"]
    home -->|"heart icon"| profile["profile.dart<br/>data entry form (no-op)"]

    bmi --> assets[("assets/*.png<br/>category illustrations")]
    bmi --> toast["fluttertoast"]
    bmi --> links["url_launcher<br/>external articles"]

    shell -->|"write on every tab tap"| firestore[("Cloud Firestore<br/>collection: data")]
```

## Tech stack

Versions are taken from `pubspec.yaml` (constraint) and `pubspec.lock` (resolved).

| Area | Package | Constraint | Locked |
|---|---|---|---|
| SDK | Dart | `>=2.17.6 <3.0.0` | — |
| SDK | Flutter | `>=2.10.0` (from lock file) | — |
| Backend | `firebase_core` | `^2.4.0` | 2.4.0 |
| Backend | `cloud_firestore` | `^4.3.0` | 4.3.0 |
| Backend | `firebase_database` | `^10.0.8` | 10.0.8 (declared, only used in commented-out code) |
| UI | `fluttertoast` | `^8.1.1` | 8.1.2 |
| UI | `url_launcher` | `^6.1.6` | 6.1.7 |
| UI | `cupertino_icons` | `^1.0.5` | 1.0.5 |
| UI | `fluttericon` (dev_dependencies, but imported by `home.dart`) | `^2.0.0` | 2.0.0 |
| Unused | `provider`, `english_words` | `^5.0.0`, `^4.0.0` | 5.0.0, 4.0.0 |
| Lints | `flutter_lints` | `^2.0.1` | 2.0.1 |

Platform folders in the repo: `android/`, `ios/`, `web/`.

- Android: `applicationId com.mjd.bmihealth_malaysia`, `minSdkVersion 19`, `targetSdkVersion 31`, `compileSdkVersion 33`, Gradle 7.4, Google Services Gradle plugin 4.3.14.
- iOS: deployment target 9.0 in the Xcode project.
- Web: the folder exists but has no Firebase web configuration (see known issues).

## Getting started

### Prerequisites

- **Flutter 3.7.x with Dart 2.19** (recommended: Flutter 3.7.12, which CI uses). `pubspec.lock` was produced with a Dart 2 SDK (`>=2.17.6 <3.0.0`).
- A Firebase project of your own. The Firebase config files are **not** in the repository.
- Android Studio / Android SDK for Android, or Xcode for iOS.

### Install

```bash
git clone https://github.com/Syf-Almjd/HealthyUPlus.git
cd HealthyUPlus
flutter pub get
```

### Configure Firebase

`main.dart` calls `Firebase.initializeApp()` with no options, and the Android build applies the `com.google.gms.google-services` plugin, so the native config files are required:

1. Create a Firebase project and register an Android app with package name `com.mjd.bmihealth_malaysia` and/or an iOS app.
2. Put `google-services.json` in `android/app/`.
3. Put `GoogleService-Info.plist` in `ios/Runner/` (and add it to the Runner target in Xcode).
4. Enable Cloud Firestore. The app writes to a collection named `data`.

Do not commit these files to a public repository.

### Run

```bash
flutter run            # on a connected Android device/emulator or iOS simulator
```

### Test and analyze

```bash
flutter analyze --no-fatal-infos --no-fatal-warnings
flutter test
```

The tests do not need Firebase or a device.

## Project structure

```
HealthyUPlus/
├── lib/
│   ├── main.dart                  # App entry, Firebase init, bottom navigation shell
│   ├── MainPages/
│   │   ├── home.dart              # Food / calories list (placeholder data)
│   │   ├── BMICalculator.dart     # BMI calculator, categories, advice and links
│   │   └── profile.dart           # Data entry form (Firebase write commented out)
│   └── Pages/
│       ├── detailsPage.dart       # Food details screen (placeholder)
│       └── healthy.dart           # "Profile" tab placeholder
├── assets/                        # BMI category images, plate images, Montserrat font files
├── test/
│   └── bmi_calculator_test.dart   # Widget tests for the BMI calculator
├── android/  ios/  web/           # Platform projects
├── docs/
│   └── marketing-plan.md          # Original business / marketing plan (previous README)
├── .github/                       # CI workflow, issue and PR templates
├── analysis_options.yaml          # flutter_lints
└── pubspec.yaml
```

## Security considerations

- **No authentication.** The app has no sign-in. Firebase Auth is a commented-out dependency.
- **Unauthenticated Firestore writes.** Every bottom-navigation tap runs `FirebaseFirestore.instance.collection('data').add({'text': 'data added through app'})` (`lib/main.dart`). This only works if your Firestore security rules allow unauthenticated writes. Lock the rules down, or remove this test write before using a real Firebase project.
- **Firebase config not committed.** `google-services.json`, `GoogleService-Info.plist` and `firebase_app_id_file.json` were removed from the repository (commits `9f5a8d2`, `abd9ad3`, `a2e25ac`). They are not listed in `.gitignore`.
- **External links.** The URLs in `BMICalculator.dart` are hard-coded and open in the platform browser through `url_launcher`. The Android manifest declares `INTERNET` and a `VIEW` intent query for this.
- **No personal data stored.** BMI inputs stay in memory and are not saved. The profile form collects name, age and salary but does not send them anywhere, because the write is commented out.

## Testing

`test/bmi_calculator_test.dart` has 8 widget tests for the BMI calculator screen:

- the result section is hidden until "Calculate" is pressed;
- BMI value, advice text and category image for six inputs covering all five bands, including the 18.5 boundary;
- a test that records a **known issue**: pressing "Calculate" with empty fields throws a `FormatException`.

The other screens (Home, details, profile, navigation shell) have no tests. `main.dart` needs Firebase, so it is not covered.

CI (`.github/workflows/ci.yml`) runs `flutter analyze` and `flutter test` on Flutter 3.7.12 for every push and pull request. Analyzer infos and warnings do not fail the build, because the existing code has many lint findings (mostly `prefer_const_constructors` and naming rules).

## Limitations and known issues

- **Old toolchain.** The project targets Dart 2 / Flutter 3.7. On current Flutter stable (checked with 3.38.5), `flutter analyze` reports a compile error: `TextTheme.overline` no longer exists (`lib/Pages/healthy.dart`). Dependencies are several major versions behind (for example `firebase_core` 2.x, `cloud_firestore` 4.x).
- **Empty input crashes the calculation.** The "required" toasts show, but the code still calls `double.parse` on empty text, which throws. Non-numeric input fails the same way.
- **Gender and age are collected but not used** in the BMI calculation or advice.
- **Category boundaries overlap** (for example 22.9 is matched by the "normal" band first). The thresholds look like Asian BMI cut-offs, but the code does not state a source.
- **Placeholder screens.** Home, details, profile form and the "Profile" tab have no real data or behaviour (see [UI prototypes](#ui-prototypes-placeholder-data-no-logic)).
- **Test write to Firestore** on every tab tap, plus a `StreamBuilder` that is created inside `onTap` and never shown.
- **Montserrat font not registered.** The `.ttf` files are in `assets/`, but `pubspec.yaml` has no `fonts:` section, so `fontFamily: 'Montserrat'` falls back to the default font. `assets/plate1-6.png` are declared but not used.
- **Web not configured.** `web/index.html` has no Firebase config, and `Firebase.initializeApp()` is called without `FirebaseOptions`, so the web build is not expected to start.
- **Untested builds.** No Android or iOS build has been verified for this README. Building needs your own Firebase config files.
- **Unused dependencies:** `provider`, `english_words`, `firebase_database`.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Bug reports and feature requests use the templates in `.github/ISSUE_TEMPLATE/`.

## License

This repository has no license file, so no open-source license is granted. Ask the repository owner before reusing the code.
