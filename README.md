# Floreal-App

> **A Privacy-First, Offline-Capable Menstrual Cycle & Holistic Wellness Tracking Application built with Flutter.**

[**Download Latest Android APK**](https://github.com/hammadmunir959/Florael-App/releases/latest/download/app-release.apk) | [**View All Releases & App Bundles**](https://github.com/hammadmunir959/Florael-App/releases)

---

## Download & Installation

Download the latest Android APK directly to your mobile device:

- **[Download Latest Android APK (app-release.apk)](https://github.com/hammadmunir959/Florael-App/releases/latest/download/app-release.apk)**
- **[View All Releases (APK & AAB)](https://github.com/hammadmunir959/Florael-App/releases)**

---

## Overview

**Florael** is a modern, privacy-focused menstrual health and cycle prediction application. Built with Flutter, Riverpod, and Drift (SQLite), Florael empowers users to track their cycles, symptoms, moods, and fertility windows without compromising their personal data.

Unlike cloud-dependent tracking apps, **Florael operates 100% offline**. All health data, cycle logs, and personal insights remain strictly on the user's local device, secured with biometric authentication and encrypted key-value storage.

---

## Key Features

### 1. Intelligent Cycle & Phase Tracking
- **Interactive Cycle Wheel**: Visualize current cycle day, phase (Menstrual, Follicular, Ovulatory, Luteal), and predicted ovulation window.
- **Adaptive Prediction Engine**: Medical-grade algorithm predicting future cycle lengths, period start dates, and fertility windows based on historical trends.
- **Goal-Driven Dashboards**: Tailor the app interface and recommendations to specific personal goals:
  - **Just Tracking**: Clean, stress-free overview of upcoming cycles.
  - **Trying to Conceive (TTC)**: Focus on fertility peak days, ovulation windows, and BBT (Basal Body Temperature) tracking.
  - **Avoid Pregnancy**: Clear notifications of fertile and infertile windows.

### 2. Daily Check-in & Comprehensive Logging
- Log flow intensity (Light, Medium, Heavy, Spotting).
- Track physical symptoms (Cramps, Headache, Bloating, Acne, Fatigue, Nausea, Backache).
- Log moods and energy levels (Happy, Anxious, Irritable, Energetic, Tired, Calm).
- Record cervical mucus types, sexual activity, and custom notes.

### 3. Health Insights & Doctor-Ready Reports
- **Interactive Charts**: Powered by `fl_chart` to analyze cycle length variations, symptom frequency, and temperature shifts over time.
- **Automated Health Insights**: Dynamic advice tailored to the user's active phase and logged symptoms.
- **Export Medical PDF**: Generate comprehensive PDF reports formatted for medical consultations, exportable directly to files or shared via `share_plus`.
- **CSV Data Export**: Full control over data backup and export.

### 4. Smart Notifications & Reminders
- Discreet period start reminders.
- Ovulation & fertile window alerts.
- Daily check-in prompts and contraceptive/medication reminders.
- Scheduled locally via `flutter_local_notifications` and `workmanager` without external servers.

### 5. Educational Hub
- In-app curated articles on menstrual hygiene, hormone health, cycle phases, and reproductive health.
- Formatted markdown article reader powered by `flutter_markdown`.

### 6. Uncompromising Security & Privacy
- **100% Offline-First**: No user accounts required, zero external cloud synchronization, zero telemetry or data broker tracking.
- **Biometric Security**: Protect app access with device Fingerprint/FaceID or PIN code via `local_auth`.
- **Secure Key Storage**: Key configuration data encrypted with `flutter_secure_storage`.

---

## Technology Stack

| Layer | Technologies Used |
| :--- | :--- |
| **Framework** | [Flutter](https://flutter.dev) (Dart SDK `^3.12.1`) |
| **State Management** | [Riverpod](https://riverpod.dev) (`flutter_riverpod`, `riverpod_annotation`) |
| **Local Database** | [Drift](https://drift.simonbinder.eu) (Reactive SQLite interface for Dart) |
| **Security & Auth** | `flutter_secure_storage`, `local_auth` (Biometrics / App Lock) |
| **Data Visualization** | `fl_chart` |
| **PDF & Export** | `pdf`, `printing`, `csv`, `share_plus` |
| **Background Services** | `flutter_local_notifications`, `timezone`, `workmanager` |
| **UI & Typography** | Google Fonts (`Inter`, `Outfit`), Material 3 Design |

---

## Project Architecture

```
lib/
├── core/                           # Shared design system, themes, database, and utility extensions
│   ├── database/                   # Drift SQLite schema, DAOs, and database initialization
│   ├── theme/                      # Florael color tokens, typography, and Material 3 themes
│   └── utils/                      # Date formatters, helpers, and constants
│
└── modules/                        # Feature-based modular structure
    ├── cycle_core/                 # Phase calculations, prediction engine, cycle wheel & dashboard widgets
    ├── symptom_mood/               # Daily check-in screens, logging options, and history views
    ├── insights/                   # Insight feed generators, analytics engine, and trend charts
    ├── insights_reports/           # Medical PDF report generator & export services
    ├── reminders/                  # Notification scheduler, background tasks, and reminder management
    ├── education/                  # Educational articles data DAO, repository, and reader UI
    ├── onboarding/                 # Initial setup wizard & profile initialization controller
    └── settings/                   # App lock, biometric toggle, privacy settings, and data reset
```

---

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (`>= 3.12.1`)
- [Dart SDK](https://dart.dev/get-started/sdk)
- Android Studio / VS Code with Flutter extensions

### Installation & Setup

1. **Clone the repository**:
   ```bash
   git clone https://github.com/hammadmunir959/Floreal-App.git
   cd Floreal-App
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Run Code Generation** (Drift DB DAOs & Riverpod Generators):
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Run the Application**:
   ```bash
   # Run on connected device or emulator
   flutter run
   ```

---

## Testing & Verification

To run unit and integration tests across prediction engine, database DAOs, and notification schedulers:

```bash
flutter test
```

---

## License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.
