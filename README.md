# HealthyU+

**A Flutter nutrition and BMI app prototype with a full marketing plan, built as a team academic project in Malaysia (2023).**

[![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Firebase](https://img.shields.io/badge/Firebase-core%20%7C%20Firestore-FFCA28?logo=firebase&logoColor=black)](https://firebase.google.com)
[![Last commit](https://img.shields.io/github/last-commit/Syf-Almjd/HealthyUPlus)](https://github.com/Syf-Almjd/HealthyUPlus/commits)
[![Stars](https://img.shields.io/github/stars/Syf-Almjd/HealthyUPlus?style=flat)](https://github.com/Syf-Almjd/HealthyUPlus/stargazers)

> **Academic project.** HealthyU+ started as a team assignment: design a nutrition app and the go-to-market plan around it. The Flutter code here is the early client prototype; the marketing plan is preserved in [`docs/MARKETING_PLAN.md`](docs/MARKETING_PLAN.md). It is not a production app and has no live deployment.

## What it does

The prototype combines a **BMI calculator** with food-calorie browsing screens. The calculator takes height, weight, age and gender, classifies the result, and shows advice plus curated reading links for the user's category.

## Features

- **BMI calculator** - height (cm) and weight (kg) input, `BMI = weight / height^2 * 10000`, result shown with an illustration for the category.
- **BMI category bands** - thresholds at 18.5, 22.9, 24.9 and 29.9 (tighter than the standard WHO cut-offs, in the spirit of Asian-population guidance), each with its own advice text and three external reading links (opened with `url_launcher`).
- **Food and calorie cards** - a home feed of dishes with a details screen (nutrition panels, hero transitions). Content is placeholder data.
- **Bottom navigation** with Home, BMI and Profile tabs. The Profile tab is a stub.
- **Firebase initialisation** (`firebase_core`, `cloud_firestore`, `firebase_database`) wired in for backend experiments; no production data model is implemented.

## Tech stack

| Layer | Technology |
|---|---|
| Framework | Flutter (Dart, SDK `>=2.17.6 <3.0.0`) |
| State | `StatefulWidget` + `provider` (declared) |
| Backend (experimental) | Firebase Core, Cloud Firestore, Realtime Database |
| UI / utilities | Material, `fluttertoast`, `fluttericon`, Montserrat font, `url_launcher` |

## Architecture

```mermaid
flowchart TD
    A["main.dart<br/>Firebase.initializeApp + MaterialApp"] --> B["Bottom navigation"]
    B --> C["Home<br/>food and calorie cards"]
    B --> D["BMI calculator"]
    B --> E["Profile (stub)"]
    C --> F["DetailsPage<br/>nutrition panels"]
    D --> G["BMI formula + category bands"]
    G --> H["Advice text, illustration,<br/>external reading links"]
    A -.-> I[("Firebase<br/>Firestore / Realtime DB")]
```

## Project structure

```text
HealthyUPlus/
├── lib/
│   ├── main.dart              # app entry, Firebase init, bottom navigation
│   ├── MainPages/
│   │   ├── home.dart          # food / calorie feed
│   │   ├── BMICalculator.dart # BMI input, classification, advice
│   │   └── profile.dart       # profile stub
│   └── Pages/                 # details page and placeholder screens
├── assets/                    # BMI category art, plate images, Montserrat fonts
├── android/ ios/ web/         # platform runners
├── docs/MARKETING_PLAN.md     # original team marketing plan
└── pubspec.yaml
```

## Getting started

**Prerequisites:** Flutter SDK (Dart 2.17+ era; a newer SDK may need `flutter pub upgrade` and minor migration), plus a Firebase project.

```bash
git clone https://github.com/Syf-Almjd/HealthyUPlus.git
cd HealthyUPlus
flutter pub get
```

**Firebase setup.** The repository does not ship Firebase client configuration. `main.dart` calls `Firebase.initializeApp()`, so supply your own project config before running:

1. Create a Firebase project and register the Android/iOS app.
2. Place `google-services.json` in `android/app/` and `GoogleService-Info.plist` in `ios/Runner/` (or generate `firebase_options.dart` with the FlutterFire CLI).

```bash
flutter run
```

## Status

Archived coursework (last activity mid-2023). Several screens are placeholders and the dependency versions are from that period.

## Project documentation

The original team write-up - market analysis, competitor comparison, SWOT, pricing, promotion plan and action timeline - lives in [`docs/MARKETING_PLAN.md`](docs/MARKETING_PLAN.md).

## Author

**Saif Almajd** - software engineer (Flutter / full-stack). Listed as software engineer in the team's action plan. GitHub: [@Syf-Almjd](https://github.com/Syf-Almjd)
