import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LearningSnapshot {
  const LearningSnapshot({
    this.savedTermIds = const {},
    this.understoodTermIds = const {},
    this.reviewTermIds = const {},
    this.completedChecklistIds = const {},
    this.recentSearches = const [],
    this.recentViewedTermIds = const [],
    this.bestQuizPercent = 0,
    this.lastQuizPercent = 0,
    this.quizAttempts = 0,
    this.themeMode = ThemeMode.system,
  });

  final Set<String> savedTermIds;
  final Set<String> understoodTermIds;
  final Set<String> reviewTermIds;
  final Set<String> completedChecklistIds;
  final List<String> recentSearches;
  final List<String> recentViewedTermIds;
  final int bestQuizPercent;
  final int lastQuizPercent;
  final int quizAttempts;
  final ThemeMode themeMode;
}

class StorageService {
  static const _kSaved = 'wt_saved_terms';
  static const _kUnderstood = 'wt_understood_terms';
  static const _kReview = 'wt_review_terms';
  static const _kChecklist = 'wt_completed_checklist';
  static const _kRecentSearches = 'wt_recent_searches';
  static const _kRecentViewed = 'wt_recent_viewed_terms';
  static const _kBestQuiz = 'wt_best_quiz_percent';
  static const _kLastQuiz = 'wt_last_quiz_percent';
  static const _kQuizAttempts = 'wt_quiz_attempts';
  static const _kThemeMode = 'wt_theme_mode';

  SharedPreferences? _prefs;

  Future<SharedPreferences> _instance() async {
    return _prefs ??= await SharedPreferences.getInstance();
  }

  Future<LearningSnapshot> load() async {
    final prefs = await _instance();
    final themeName = prefs.getString(_kThemeMode) ?? 'system';
    final themeMode = switch (themeName) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };

    return LearningSnapshot(
      savedTermIds: (prefs.getStringList(_kSaved) ?? const []).toSet(),
      understoodTermIds: (prefs.getStringList(_kUnderstood) ?? const []).toSet(),
      reviewTermIds: (prefs.getStringList(_kReview) ?? const []).toSet(),
      completedChecklistIds: (prefs.getStringList(_kChecklist) ?? const []).toSet(),
      recentSearches: prefs.getStringList(_kRecentSearches) ?? const [],
      recentViewedTermIds: prefs.getStringList(_kRecentViewed) ?? const [],
      bestQuizPercent: prefs.getInt(_kBestQuiz) ?? 0,
      lastQuizPercent: prefs.getInt(_kLastQuiz) ?? 0,
      quizAttempts: prefs.getInt(_kQuizAttempts) ?? 0,
      themeMode: themeMode,
    );
  }

  Future<void> saveSets({
    required Set<String> savedTermIds,
    required Set<String> understoodTermIds,
    required Set<String> reviewTermIds,
    required Set<String> completedChecklistIds,
  }) async {
    final prefs = await _instance();
    await prefs.setStringList(_kSaved, savedTermIds.toList()..sort());
    await prefs.setStringList(_kUnderstood, understoodTermIds.toList()..sort());
    await prefs.setStringList(_kReview, reviewTermIds.toList()..sort());
    await prefs.setStringList(_kChecklist, completedChecklistIds.toList()..sort());
  }

  Future<void> saveRecentSearches(List<String> searches) async {
    final prefs = await _instance();
    await prefs.setStringList(_kRecentSearches, searches);
  }

  Future<void> saveRecentViewedTermIds(List<String> termIds) async {
    final prefs = await _instance();
    await prefs.setStringList(_kRecentViewed, termIds);
  }

  Future<void> saveQuizStats({
    required int bestPercent,
    required int lastPercent,
    required int attempts,
  }) async {
    final prefs = await _instance();
    await prefs.setInt(_kBestQuiz, bestPercent);
    await prefs.setInt(_kLastQuiz, lastPercent);
    await prefs.setInt(_kQuizAttempts, attempts);
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    final prefs = await _instance();
    final value = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await prefs.setString(_kThemeMode, value);
  }
}
