# WorkTerms — Flutter Source Code

This folder contains the **WorkTerms Glossary** Flutter application (Android & Web).

## Run & Verify

```powershell
cd Source-Code
flutter pub get --offline
flutter analyze
flutter test
flutter run -d chrome --web-port=8080
```

## Architecture

- `lib/models/glossary_term.dart` — Core domain models and enums.
- `lib/services/glossary_data.dart` — Curated work agreement terms, scenario quiz questions, and checklists.
- `lib/services/storage_service.dart` — Local offline persistence via `SharedPreferences`.
- `lib/providers/learning_controller.dart` — Reactive state, search/filtering, progress tracking, and persistence sync.
- `lib/theme/app_theme.dart` — Material 3 light & dark themes.
- `lib/screens/` — Home, Glossary, Term Detail, Practice (Quiz & Flashcards), Saved, and Guides screens.
- `lib/widgets/` — Reusable `ProgressSummaryCard` and `TermCard` components.

For the full audit of existing features, missing functionality, and potential issues, see [../PROJECT_ANALYSIS.md](../PROJECT_ANALYSIS.md).
