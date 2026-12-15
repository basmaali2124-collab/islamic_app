# Islamic App (Flutter)

A daily companion app with **prayer times**, the **Holy Quran**, morning and evening **azkar**, a digital **tasbeeh** and **reminders**. Your progress is saved **locally** (Hive), with no account needed. Prayer times and the Quran text need an internet connection.

## Features

- **Home:** Hijri and Gregorian dates, the next prayer with the time remaining, and quick access to the main sections.
- **Prayer times:** daily times from the Aladhan API (currently set to Menofia, Egypt), with the next prayer highlighted.
- **Quran:** all 114 surahs in Uthmani script, continue reading from where you stopped, and surah bookmarks.
- **Azkar:** morning and evening azkar in Arabic and English, with a counter and progress bar for each one. Counts reset daily.
- **Tasbeeh:** tap to count towards a target, and add your own tasbihs.
- **Notifications:** turn prayer alerts on or off for each prayer, and add your own one-time or daily reminders.

## Tech stack

`hive` · `dio` · `flutter_local_notifications` · `timezone` · `persistent_bottom_nav_bar` · Aladhan API · AlQuran Cloud API

State is managed with `setState` and `ChangeNotifier`.

## Architecture

Organised by feature.

```
lib/
├── features/          # home, prayer_time, Quran, azkar, tasbeeh, notifications
├── app.dart
├── app_layout.dart    # bottom navigation
└── main.dart
```

```
UI ──► Services ──► APIs / Hive / Local notifications
```

## Getting started

Requires Flutter (Dart `^3.10.4`). No API keys are needed.

```bash
git clone https://github.com/basmaali2124-collab/islamic_app.git
cd islamic_app
flutter pub get
flutter run
```

Notifications are currently set up for **Android** only, using the Cairo time zone. Allow notifications when the app asks.

**Screen Recording:** [🎬 Watch Demo](https://drive.google.com/file/d/1oBcSpTdSbmr0yt9NyHXSH8Q8WgKWVWAg/view?usp=sharing)

## Author

Basma Ali