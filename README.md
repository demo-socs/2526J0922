# WorkTerms Glossary

> **Domain:** `workterms`  
> **Platform:** Android & Web (Flutter)  
> **Status:** Complete offline-first prototype

---

## Description

People starting a new job, reviewing an offer, or handling a workplace change often do not know where to begin when trying to understand work agreement terms. **WorkTerms Glossary** provides a structured, plain-language awareness resource covering essential definitions, employee rights, employee responsibilities, and practical guidance.

Learners can search and filter terms by topic or study status, explore real-world scenarios, check their understanding through a scenario-based quiz and flashcards, revisit bookmarked or needs-review items, and follow interactive awareness checklists—all offline-first with local persistence using `SharedPreferences`.

---

## Key Features

- **Home Overview & Progress Tracking:** Displays mastery progress, saved/review counts, best quiz score, quick-start actions, a daily term spotlight, and topic progress breakdown.
- **Searchable Glossary:** 20 curated work agreement terms across 5 topics (*Contracts & Role*, *Pay & Hours*, *Leave & Time Off*, *Rights & Safety*, *Ending Employment*) with instant keyword search, recent searches (with clear confirmation), topic filters, and status filters (`All`, `Saved`, `Understood`, `Needs Review`).
- **Detailed Term Guide:** Plain-language explanation, real-world example scenario, **Your Rights**, **Your Responsibilities**, **Practical Guidance**, tappable related terms, and study-state toggles.
- **Practice Activities:** Two interactive modes—a 12-question **Scenario Quiz** (filterable by topic or needs-review terms, with instant explanations and missed-term review) and **Flashcards** (tap to flip and mark *Got It* or *Review Again*).
- **Saved & Progress Hub:** Revisit bookmarked terms, needs-review terms, and completed terms in one organized view with helpful empty states.
- **Awareness Guides:** 4 interactive checklists (*Before You Sign*, *Reading Your Payslip*, *Rights & Speaking Up*, *Leaving a Job Smoothly*) persisted locally.
- **Material 3 UI & Theme Support:** Accessible light, dark, and system theme switching.

---

## Project Structure

```text
.
├── Source-Code/
│   ├── lib/
│   │   ├── main.dart
│   │   ├── app.dart
│   │   ├── theme/app_theme.dart
│   │   ├── models/glossary_term.dart
│   │   ├── providers/learning_controller.dart
│   │   ├── services/
│   │   │   ├── glossary_data.dart
│   │   │   └── storage_service.dart
│   │   ├── widgets/
│   │   │   ├── progress_summary_card.dart
│   │   │   └── term_card.dart
│   │   └── screens/
│   │       ├── home_screen.dart
│   │       ├── glossary_screen.dart
│   │       ├── term_detail_screen.dart
│   │       ├── practice_screen.dart
│   │       ├── saved_screen.dart
│   │       └── guides_screen.dart
│   ├── test/widget_test.dart
│   └── pubspec.yaml
├── apk/
├── assets/
├── setup/
├── CHANGELOG.md
└── README.md
```

---

## Getting Started

```bash
cd Source-Code
flutter pub get
flutter run
```

To run static analysis and tests:

```bash
cd Source-Code
flutter analyze
flutter test
```
