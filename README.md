# MeetingMemo

> **Platform:** Android / Web (Flutter)  
> **Latest Release:** `v1.0.0`  
> **Status:** Prototype

---

## Description

MeetingMemo is a simple meeting notes and action-item manager built with Flutter and Material 3. It helps students, teams and professionals capture meetings quickly, separate decisions and tasks from notes, and track follow-ups in one place.

Users can create meetings with a title, date, participants, notes and decisions, then review everything from a detail screen. Notes can be auto-separated into decisions and action items, and each task can be completed, deleted or flagged when overdue.

All data is stored locally on the device using `shared_preferences`, so the app works offline without any backend. The interface uses a clean teal Material 3 theme with light and dark mode support, bottom navigation, search and summary tools.

---

## Key Features

- **Meeting Management:** Create meetings with title, date picker, participants, notes and decisions.
- **Home Dashboard:** View total meetings, pending tasks, overdue tasks and completed tasks with search by title, participant or notes.
- **Meeting Details:** View all meeting information, edit notes, delete meetings with confirmation, and manage decisions and action items.
- **Auto Separate Notes:** Parse notes lines containing decided/decision or todo/task/action into decisions and tasks automatically.
- **Action Item Tracker:** See pending tasks from all meetings, sorted with overdue first, with filters for All, Pending, Done and Overdue.
- **Summary and Sharing:** Generate a clean meeting summary, copy it to the clipboard, or send it by email using `url_launcher`.
- **Local Persistence:** Meetings, tasks and decisions are saved as JSON with `shared_preferences`; three sample meetings are seeded on first launch.
- **Material 3 UI:** Teal seed theme, rounded cards, responsive spacing, empty states and light/dark mode support.

---

## Screenshots

<!-- Add screenshots to assets/screenshots/ and update the paths below. -->

| Home | Meeting Details | Tracker | Summary |
| :---: | :---: | :---: | :---: |
| _Screenshot placeholder_ | _Screenshot placeholder_ | _Screenshot placeholder_ | _Screenshot placeholder_ |

Suggested files:
- `assets/screenshots/01-home.png`
- `assets/screenshots/02-meeting-details.png`
- `assets/screenshots/03-tracker.png`
- `assets/screenshots/04-summary.png`

---

## Technology Used

| Category | Technology / Tool |
|---|---|
| **Framework & Language** | Flutter, Dart |
| **UI & Design** | Material 3, custom teal light/dark theme |
| **Local Storage** | `shared_preferences` (JSON) |
| **Sharing** | `url_launcher` (mailto) |
| **Testing & Quality** | `flutter_test`, `flutter analyze` |
| **Version Control** | Git, GitHub |

---

## Project Structure

```text
.
├── Source-Code/        # Flutter application (lib/, android/, web/, test/, pubspec.yaml)
│   └── lib/
│       ├── models/     # Meeting and ActionItem models
│       ├── screens/    # Home, CreateMeeting, MeetingDetail, Tracker, Summary
│       ├── services/   # Storage, notes parser, summary builder
│       ├── main.dart
│       └── theme.dart
├── apk/                # Release APK output folder
├── assets/             # Screenshots and other assets
├── setup/              # Template setup and workflow files
├── .agents/            # Commit progression changelog skill
├── CHANGELOG.md        # Commit progression log
└── README.md
```

---

## How to Run

### Prerequisites
- Flutter SDK (stable)
- Android Studio / Android SDK (for Android) or Chrome (for web)

### Run Locally
```bash
git clone https://github.com/akshaya25bsccs-ctrl/MOC1.git
cd MOC1/Source-Code
flutter pub get
flutter run
```

### Build Release APK
```bash
cd Source-Code
flutter build apk --release
```

Copy `Source-Code/build/app/outputs/flutter-apk/app-release.apk` to `apk/MeetingMemo.apk`.

---

## Testing & Verification

| Check | Command | Result |
|---|---|---|
| Static Analysis | `flutter analyze --no-pub` | No errors or warnings |
| Widget Tests | `flutter test` | Pass |
| Release Build | `flutter build apk --release` | Pending |

---

## Changelog

Every milestone is tracked in [CHANGELOG.md](CHANGELOG.md).
