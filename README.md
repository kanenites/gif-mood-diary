# GIF Mood Diary

A Flutter app for logging daily moods, each paired with a GIF, using the Provider package for state management.

## What It Does

Select a mood from a list, attach a matching GIF, and build a simple visual diary of how you've been feeling over time — all stored in app state via `ChangeNotifierProvider`.

## Tech Stack

- Flutter / Dart
- Provider (state management)

## Project Structure

```
lib/
├── main.dart        # App entry point and home page
├── provider.dart     # MoodProvider — state management
└── selectpage.dart   # Mood + GIF selection screen
```

## Running the App

```bash
git clone https://github.com/kanenites/gifapp.git
cd gifapp
flutter pub get
flutter run
```

---

*Built under Kunal's Lab.*
