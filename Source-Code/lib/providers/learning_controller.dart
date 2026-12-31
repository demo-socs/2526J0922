import 'package:material_ui/material_ui.dart';

import '../models/glossary_term.dart';
import '../services/glossary_data.dart';
import '../services/storage_service.dart';

class LearningController extends ChangeNotifier {
  LearningController({StorageService? storage})
      : _storage = storage ?? StorageService();

  final StorageService _storage;

  final Set<String> _savedTermIds = {};
  final Set<String> _understoodTermIds = {};
  final Set<String> _reviewTermIds = {};
  final Set<String> _completedChecklistIds = {};
  final List<String> _recentSearches = [];
  final List<String> _recentViewedTermIds = [];

  int _bestQuizPercent = 0;
  int _lastQuizPercent = 0;
  int _quizAttempts = 0;
  ThemeMode _themeMode = ThemeMode.system;

  String _searchQuery = '';
  TermCategory? _selectedCategory;
  TermFilterMode _filterMode = TermFilterMode.all;
  bool _isLoaded = false;

  bool get isLoaded => _isLoaded;
  ThemeMode get themeMode => _themeMode;
  String get searchQuery => _searchQuery;
  TermCategory? get selectedCategory => _selectedCategory;
  TermFilterMode get filterMode => _filterMode;

  Set<String> get savedTermIds => Set.unmodifiable(_savedTermIds);
  Set<String> get understoodTermIds => Set.unmodifiable(_understoodTermIds);
  Set<String> get reviewTermIds => Set.unmodifiable(_reviewTermIds);
  Set<String> get completedChecklistIds => Set.unmodifiable(_completedChecklistIds);
  List<String> get recentSearches => List.unmodifiable(_recentSearches);
  List<String> get recentViewedTermIds => List.unmodifiable(_recentViewedTermIds);

  List<GlossaryTerm> get recentlyViewedTerms => _recentViewedTermIds
      .map(GlossaryData.findById)
      .whereType<GlossaryTerm>()
      .toList();

  List<GlossaryTerm> get bookmarkedTerms =>
      GlossaryData.terms.where((t) => _savedTermIds.contains(t.id)).toList();

  List<GlossaryTerm> bookmarkedTermsForCategory(TermCategory? category) {
    return GlossaryData.terms.where((t) {
      if (!_savedTermIds.contains(t.id)) return false;
      return category == null || t.category == category;
    }).toList();
  }

  int savedCountForCategory(TermCategory category) {
    return GlossaryData.terms
        .where((t) => t.category == category && _savedTermIds.contains(t.id))
        .length;
  }

  int get totalChecklistItems =>
      GlossaryData.guides.fold<int>(0, (sum, g) => sum + g.items.length);

  int get completedChecklistCount => _completedChecklistIds.length;

  int get totalTerms => GlossaryData.terms.length;
  int get savedCount => _savedTermIds.length;
  int get understoodCount => _understoodTermIds.length;
  int get reviewCount => _reviewTermIds.length;
  int get bestQuizPercent => _bestQuizPercent;
  int get lastQuizPercent => _lastQuizPercent;
  int get quizAttempts => _quizAttempts;

  double get masteryProgress {
    if (totalTerms == 0) return 0;
    return _understoodTermIds.length / totalTerms;
  }

  GlossaryTerm get termOfTheDay {
    final dayIndex = DateTime.now().difference(DateTime(2026, 1, 1)).inDays.abs();
    return GlossaryData.terms[dayIndex % GlossaryData.terms.length];
  }

  Future<void> load() async {
    final snapshot = await _storage.load();
    final validTermIds = GlossaryData.terms.map((t) => t.id).toSet();
    final validChecklistIds = GlossaryData.guides
        .expand((guide) => guide.items.map((item) => item.id))
        .toSet();

    _savedTermIds
      ..clear()
      ..addAll(snapshot.savedTermIds.where(validTermIds.contains));
    _understoodTermIds
      ..clear()
      ..addAll(snapshot.understoodTermIds.where(validTermIds.contains));
    _reviewTermIds
      ..clear()
      ..addAll(snapshot.reviewTermIds.where(validTermIds.contains));
    _completedChecklistIds
      ..clear()
      ..addAll(snapshot.completedChecklistIds.where(validChecklistIds.contains));
    _recentSearches
      ..clear()
      ..addAll(snapshot.recentSearches);
    _recentViewedTermIds
      ..clear()
      ..addAll(snapshot.recentViewedTermIds.where(validTermIds.contains));
    _bestQuizPercent = snapshot.bestQuizPercent.clamp(0, 100);
    _lastQuizPercent = snapshot.lastQuizPercent.clamp(0, 100);
    _quizAttempts = snapshot.quizAttempts < 0 ? 0 : snapshot.quizAttempts;
    _themeMode = snapshot.themeMode;
    _isLoaded = true;
    notifyListeners();
  }

  bool isSaved(String termId) => _savedTermIds.contains(termId);
  bool isUnderstood(String termId) => _understoodTermIds.contains(termId);
  bool needsReview(String termId) => _reviewTermIds.contains(termId);
  bool isChecklistDone(String itemId) => _completedChecklistIds.contains(itemId);

  List<GlossaryTerm> get filteredTerms {
    final trimmed = _searchQuery.trim();
    final scored = <(GlossaryTerm, int)>[];

    for (final term in GlossaryData.terms) {
      if (_selectedCategory != null && term.category != _selectedCategory) {
        continue;
      }
      final passesMode = switch (_filterMode) {
        TermFilterMode.all => true,
        TermFilterMode.saved => _savedTermIds.contains(term.id),
        TermFilterMode.understood => _understoodTermIds.contains(term.id),
        TermFilterMode.needsReview => _reviewTermIds.contains(term.id),
      };
      if (!passesMode) continue;

      final score = term.searchScore(trimmed);
      if (score > 0) {
        scored.add((term, score));
      }
    }

    if (trimmed.isNotEmpty) {
      scored.sort((a, b) {
        final scoreCompare = b.$2.compareTo(a.$2);
        if (scoreCompare != 0) return scoreCompare;
        return a.$1.term.compareTo(b.$1.term);
      });
    }

    return scored.map((entry) => entry.$1).toList();
  }

  List<GlossaryTerm> termsForSavedView(TermFilterMode mode) {
    return GlossaryData.terms.where((term) {
      return switch (mode) {
        TermFilterMode.saved => _savedTermIds.contains(term.id),
        TermFilterMode.understood => _understoodTermIds.contains(term.id),
        TermFilterMode.needsReview => _reviewTermIds.contains(term.id),
        TermFilterMode.all => _savedTermIds.contains(term.id) ||
            _understoodTermIds.contains(term.id) ||
            _reviewTermIds.contains(term.id),
      };
    }).toList();
  }

  int understoodCountForCategory(TermCategory category) {
    return GlossaryData.terms
        .where((t) => t.category == category && _understoodTermIds.contains(t.id))
        .length;
  }

  int checklistDoneForGuide(StudyGuide guide) {
    return guide.items.where((i) => _completedChecklistIds.contains(i.id)).length;
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void commitSearch(String query) {
    final trimmed = query.trim();
    _searchQuery = trimmed;
    if (trimmed.length >= 2) {
      _recentSearches.removeWhere((s) => s.toLowerCase() == trimmed.toLowerCase());
      _recentSearches.insert(0, trimmed);
      if (_recentSearches.length > 6) {
        _recentSearches.removeRange(6, _recentSearches.length);
      }
      _storage.saveRecentSearches(_recentSearches);
    }
    notifyListeners();
  }

  void clearRecentSearches() {
    _recentSearches.clear();
    _storage.saveRecentSearches(_recentSearches);
    notifyListeners();
  }

  void recordTermViewed(String termId) {
    if (GlossaryData.findById(termId) == null) return;
    _recentViewedTermIds.remove(termId);
    _recentViewedTermIds.insert(0, termId);
    if (_recentViewedTermIds.length > 6) {
      _recentViewedTermIds.removeRange(6, _recentViewedTermIds.length);
    }
    _storage.saveRecentViewedTermIds(_recentViewedTermIds);
    notifyListeners();
  }

  void selectCategory(TermCategory? category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setFilterMode(TermFilterMode mode) {
    _filterMode = mode;
    notifyListeners();
  }

  void clearGlossaryFilters() {
    _searchQuery = '';
    _selectedCategory = null;
    _filterMode = TermFilterMode.all;
    notifyListeners();
  }

  Future<void> toggleSaved(String termId) async {
    if (!_savedTermIds.add(termId)) {
      _savedTermIds.remove(termId);
    }
    notifyListeners();
    await _persistSets();
  }

  Future<void> removeBookmark(String termId) async {
    if (_savedTermIds.remove(termId)) {
      notifyListeners();
      await _persistSets();
    }
  }

  Future<void> addBookmark(String termId) async {
    if (GlossaryData.findById(termId) == null) return;
    if (_savedTermIds.add(termId)) {
      notifyListeners();
      await _persistSets();
    }
  }

  Future<void> clearAllBookmarks() async {
    if (_savedTermIds.isEmpty) return;
    _savedTermIds.clear();
    notifyListeners();
    await _persistSets();
  }

  Future<void> markUnderstood(String termId) async {
    if (!_understoodTermIds.add(termId)) {
      _understoodTermIds.remove(termId);
    } else {
      _reviewTermIds.remove(termId);
    }
    notifyListeners();
    await _persistSets();
  }

  Future<void> markNeedsReview(String termId) async {
    if (!_reviewTermIds.add(termId)) {
      _reviewTermIds.remove(termId);
    } else {
      _understoodTermIds.remove(termId);
    }
    notifyListeners();
    await _persistSets();
  }

  Future<void> toggleChecklistItem(String itemId) async {
    if (!_completedChecklistIds.add(itemId)) {
      _completedChecklistIds.remove(itemId);
    }
    notifyListeners();
    await _persistSets();
  }

  Future<void> resetGuideChecklist(StudyGuide guide) async {
    final guideItemIds = guide.items.map((item) => item.id).toSet();
    final before = _completedChecklistIds.length;
    _completedChecklistIds.removeAll(guideItemIds);
    if (_completedChecklistIds.length != before) {
      notifyListeners();
      await _persistSets();
    }
  }

  Future<void> recordQuizResult({required int correct, required int total}) async {
    if (total <= 0) return;
    final percent = ((correct / total) * 100).round();
    _quizAttempts += 1;
    _lastQuizPercent = percent;
    if (percent > _bestQuizPercent) {
      _bestQuizPercent = percent;
    }
    notifyListeners();
    await _storage.saveQuizStats(
      bestPercent: _bestQuizPercent,
      lastPercent: _lastQuizPercent,
      attempts: _quizAttempts,
    );
  }

  Future<void> cycleThemeMode() async {
    _themeMode = switch (_themeMode) {
      ThemeMode.system => ThemeMode.light,
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.system,
    };
    notifyListeners();
    await _storage.saveThemeMode(_themeMode);
  }

  Future<void> _persistSets() {
    return _storage.saveSets(
      savedTermIds: _savedTermIds,
      understoodTermIds: _understoodTermIds,
      reviewTermIds: _reviewTermIds,
      completedChecklistIds: _completedChecklistIds,
    );
  }
}
