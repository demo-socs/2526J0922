# WorkTerms — Project Structure & Technical Analysis

> **Repository:** `greatest` (`Source-Code/` Flutter application)  
> **Domain:** `workterms`  
> **Audit Date:** 2026-12-31  
> **Constraint:** Analysis and fixes preserve all existing repository files (no deletions).

---

## 1. Project Structure Overview

```text
greatest/
├── Source-Code/                      # Active Flutter project root
│   ├── android/                      # Android host project (Kotlin, Gradle KTS)
│   │   └── app/src/main/kotlin/com/example/rainwater_calculator/MainActivity.kt
│   ├── web/                          # Web host files (index.html, manifest.json, icons)
│   ├── lib/
│   │   ├── main.dart                 # App entrypoint & async state hydration
│   │   ├── app.dart                  # WorkTermsApp shell & 5-tab NavigationBar
│   │   ├── theme/app_theme.dart      # Material 3 light & dark ThemeData
│   │   ├── models/glossary_term.dart # TermCategory, TermDifficulty, GlossaryTerm, PracticeQuestion, StudyGuide
│   │   ├── providers/learning_controller.dart  # ChangeNotifier app state & filters
│   │   ├── services/
│   │   │   ├── glossary_data.dart    # 20 terms, 12 scenario questions, 4 study guides
│   │   │   └── storage_service.dart  # SharedPreferences offline-first persistence
│   │   ├── widgets/
│   │   │   ├── progress_summary_card.dart
│   │   │   └── term_card.dart
│   │   ├── screens/
│   │   │   ├── home_screen.dart      # Progress, quick actions, Term of the Day, topics
│   │   │   ├── glossary_screen.dart  # Search, recent searches, topic & status filters
│   │   │   ├── term_detail_screen.dart # Definition, example, rights, responsibilities, guidance
│   │   │   ├── practice_screen.dart  # Scenario Quiz + Flashcard Study
│   │   │   ├── saved_screen.dart     # Saved / Needs Review / Understood hub
│   │   │   └── guides_screen.dart    # Interactive expandable awareness checklists
│   │   ├── core/                     # Empty template directory (.gitkeep)
│   │   ├── routes/                   # Empty template directory (.gitkeep)
│   │   └── utils/                    # Empty template directory (.gitkeep)
│   ├── test/widget_test.dart         # Dataset integrity + navigation/search/quiz tests
│   ├── pubspec.yaml                  # Package manifest (name: workterms)
│   └── pubspec.lock
├── apk/                              # Release artifact output folder
├── assets/                           # Screenshots / branding assets
├── setup/                            # Template setup scripts & workflow docs
├── CHANGELOG.md                      # Template changelog history
├── PROMPT.md                         # Template build prompt
├── PROJECT_ANALYSIS.md               # This audit report
└── README.md                         # Project overview
```

---

## 2. Technologies & Dependencies

| Layer | Technology | Version / Notes |
|---|---|---|
| Framework | Flutter | Android & Web targets |
| Language | Dart | Installed SDK `3.13.7` (`pubspec.yaml` constraint `^3.13.0`) |
| UI System | `material_ui` (Material 3) | `^1.14.0` (light, dark, and system theme modes) |
| State Management | `ChangeNotifier` + `ListenableBuilder` | Built-in Flutter reactive state (`LearningController`) |
| Local Persistence | `shared_preferences` | `^2.5.3` (offline-first, no backend required) |
| Linting | `flutter_lints` | `^6.0.0` |
| App Icons | `flutter_launcher_icons` | `^0.14.3` (dev dependency, optional `assets/icon.png`) |
| Testing | `flutter_test` | Unit + widget tests |

---

## 3. Existing Implemented Features

- **Home Dashboard (`home_screen.dart`)**: Learning mastery summary card, quick-start cards, daily spotlight (*Term of the Day*), topic progress cards (`done/total`), and theme switcher (`system` / `light` / `dark`).
- **Searchable Glossary (`glossary_screen.dart`)**: Instant keyword search across term titles, definitions, explanations, categories, examples, and tags; recent searches with confirmation dialog to clear; topic filter chips; study-status filter chips (`All`, `Saved`, `Understood`, `Needs Review`).
- **Detailed Term View (`term_detail_screen.dart`)**: Plain-language explanation, real-world example scenario, *Your Rights*, *Your Responsibilities*, *Practical Guidance*, bookmark toggle, *Mark Understood* / *Needs Review* actions, and tappable related terms.
- **Practice Activities (`practice_screen.dart`)**:
  - *Scenario Quiz*: 12 multiple-choice questions filterable by topic or `Needs Review` terms, progress bar, instant feedback with explanations, score summary, and missed-term links.
  - *Flashcards*: Tap-to-flip study cards with *Got It* and *Review Again* actions.
- **Saved & Progress Hub (`saved_screen.dart`)**: Segmented view across `Saved`, `Review`, and `Done` with guided empty states.
- **Awareness Guides (`guides_screen.dart`)**: 4 expandable checklists (*Before You Sign*, *Reading Your Payslip*, *Rights & Speaking Up*, *Leaving a Job Smoothly*) with persistent completion tracking.
- **Offline Persistence (`storage_service.dart`)**: Stores bookmarks, understood terms, review queue, checklist items, recent searches, quiz stats, and theme mode locally.

---

## 4. Potential Errors & Edge Cases Found

| Severity | Location | Issue | Impact |
|---|---|---|---|
| **Medium** | `lib/providers/learning_controller.dart` (`load`) | Persisted IDs (`savedTermIds`, `understoodTermIds`, `reviewTermIds`, `completedChecklistIds`) are loaded directly without validating against current `GlossaryData` IDs. | If term/checklist IDs ever change or become stale, progress percentages could exceed `100%` or badge counts could mismatch visible items. |
| **Low** | `android/app/build.gradle.kts` & `MainActivity.kt` | Android `namespace`, `applicationId`, and Kotlin package remain `com.example.rainwater_calculator` from the starter template. | App installs under the old template ID until intentionally renamed during a release packaging step. |
| **Low** | `lib/screens/glossary_screen.dart` | Tapping a recent search chip sets `_searchController.text` without setting `TextSelection.collapsed` or promoting the term in recent searches. | Editing the selected query starts with the cursor at index 0 instead of the end. |
| **Low** | `lib/screens/practice_screen.dart` | On shorter viewports (e.g., `800×600` test/desktop window), the primary quiz start button sits near the fold; there is no copy-summary action on quiz results. | Minor discoverability friction on compact screens and no easy way to copy quiz outcomes. |
| **Low** | `lib/core/`, `lib/routes/`, `lib/utils/` | Template directories remain empty (`.gitkeep` only). | Cosmetic only; harmless and kept intact per no-deletion policy. |
| **Low** | `Source-Code/README.md` | Still contains generic template instructions rather than WorkTerms-specific details. | Confusing for new contributors opening `Source-Code/`. |

---

## 5. Missing Functionality & Enhancements

1. **Persisted ID Validation**: Filter loaded term and checklist IDs against `GlossaryData` on startup so counts and progress bars are always accurate.
2. **Flashcard Filtering**: Allow learners to study flashcards filtered by `All`, `Saved`, or `Needs Review` instead of always cycling through all 20 terms.
3. **Quiz Results Summary Copy**: Add a *Copy Summary* button on the quiz results screen using `Clipboard.setData` so learners can save or share their score and missed terms.
4. **Checklist Reset**: Let learners reset a completed awareness guide (with confirmation) so checklists like *Before You Sign* can be reused for future job offers.
5. **Direct Practice from Saved Hub**: Add a *Practice These Terms* button on `SavedScreen` whenever displayed terms have matching quiz questions.
6. **Future Roadmap (Out of Scope for Offline Prototype)**: Cloud sync/backup across devices, custom user notes per term, localized jurisdiction packs, and optional release APK/AAB signing & custom launcher icon (`assets/icon.png`).

---

## 6. Verification Baseline

- `flutter pub get --offline`: Passed (`Got dependencies!`)
- `flutter analyze`: Passed (`No issues found!`)
- `flutter test`: Passed (`All 3 tests passed!`)
