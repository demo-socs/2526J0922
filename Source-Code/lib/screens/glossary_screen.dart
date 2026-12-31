import 'package:material_ui/material_ui.dart';

import '../models/glossary_term.dart';
import '../providers/learning_controller.dart';
import '../services/glossary_data.dart';
import '../theme/app_tokens.dart';
import '../widgets/term_card.dart';
import 'term_detail_screen.dart';

class GlossaryScreen extends StatefulWidget {
  const GlossaryScreen({super.key, required this.controller});

  final LearningController controller;

  @override
  State<GlossaryScreen> createState() => _GlossaryScreenState();
}

class _GlossaryScreenState extends State<GlossaryScreen> {
  static const List<String> _suggestedKeywords = [
    'notice',
    'leave',
    'pay',
    'safety',
    'contract',
  ];

  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.controller.searchQuery);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _confirmClearRecent() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear recent searches?'),
        content: const Text('Your saved terms and study progress will not be affected.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      widget.controller.clearRecentSearches();
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final results = controller.filteredTerms;

    if (_searchController.text != controller.searchQuery && controller.searchQuery.isEmpty) {
      _searchController.clear();
    }

    final hPad = AppTokens.horizontalPadding(context);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: hPad,
        title: const Text('Glossary'),
        actions: [
          if (controller.selectedCategory != null ||
              controller.filterMode != TermFilterMode.all ||
              controller.searchQuery.isNotEmpty)
            TextButton(
              onPressed: () {
                _searchController.clear();
                controller.clearGlossaryFilters();
              },
              child: const Text('Reset'),
            ),
        ],
      ),
      body: ResponsiveContent(
        child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
            child: TextField(
              controller: _searchController,
              textInputAction: TextInputAction.search,
              onChanged: controller.setSearchQuery,
              onSubmitted: controller.commitSearch,
              decoration: InputDecoration(
                hintText: 'Search terms, rights, pay, notice…',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Clear search',
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          _searchController.clear();
                          controller.setSearchQuery('');
                        },
                      ),
              ),
            ),
          ),
          if (controller.recentSearches.isEmpty && controller.searchQuery.isEmpty)
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: hPad),
                children: [
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Text(
                        'Try:',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                  ..._suggestedKeywords.map(
                    (keyword) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ActionChip(
                        avatar: const Icon(Icons.search_rounded, size: 15),
                        label: Text(keyword),
                        onPressed: () {
                          _searchController.value = TextEditingValue(
                            text: keyword,
                            selection: TextSelection.collapsed(
                              offset: keyword.length,
                            ),
                          );
                          controller.commitSearch(keyword);
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          if (controller.recentSearches.isNotEmpty && controller.searchQuery.isEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Row(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: controller.recentSearches
                            .map(
                              (query) => Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: ActionChip(
                                  avatar: const Icon(Icons.history, size: 16),
                                  label: Text(query),
                                  onPressed: () {
                                    _searchController.value = TextEditingValue(
                                      text: query,
                                      selection: TextSelection.collapsed(
                                        offset: query.length,
                                      ),
                                    );
                                    controller.commitSearch(query);
                                  },
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Clear recent searches',
                    visualDensity: VisualDensity.compact,
                    onPressed: _confirmClearRecent,
                    icon: const Icon(Icons.delete_outline, size: 20),
                  ),
                ],
              ),
            ),
          SizedBox(
            height: 42,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text('All Topics (${GlossaryData.terms.length})'),
                    selected: controller.selectedCategory == null,
                    onSelected: (_) => controller.selectCategory(null),
                  ),
                ),
                ...TermCategory.values.map(
                  (category) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      avatar: Icon(category.icon, size: 16, color: category.color),
                      label: Text(
                        '${category.shortLabel} (${GlossaryData.termsForCategory(category).length})',
                      ),
                      selected: controller.selectedCategory == category,
                      onSelected: (selected) =>
                          controller.selectCategory(selected ? category : null),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 38,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: TermFilterMode.values.map((mode) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(mode.label),
                    selected: controller.filterMode == mode,
                    onSelected: (_) => controller.setFilterMode(mode),
                  ),
                );
              }).toList(),
            ),
          ),
          if (controller.selectedCategory != null)
            Padding(
              padding: EdgeInsets.fromLTRB(hPad, 8, hPad, 0),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: controller.selectedCategory!.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppTokens.r12),
                ),
                child: Row(
                  children: [
                    Icon(
                      controller.selectedCategory!.icon,
                      size: 16,
                      color: controller.selectedCategory!.color,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        controller.selectedCategory!.description,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
            child: Row(
              children: [
                Text(
                  controller.searchQuery.trim().isEmpty
                      ? '${results.length} ${results.length == 1 ? 'term' : 'terms'} available'
                      : '${results.length} ${results.length == 1 ? 'result' : 'results'} for "${controller.searchQuery.trim()}"',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.search_off_outlined,
                            size: 48,
                            color: scheme.onSurfaceVariant.withValues(alpha: 0.6),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'No matching terms',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Try a simpler keyword or reset your filters to view the full glossary.',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 16),
                          OutlinedButton.icon(
                            onPressed: () {
                              _searchController.clear();
                              controller.clearGlossaryFilters();
                            },
                            icon: const Icon(Icons.refresh),
                            label: const Text('Show all terms'),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: results.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final term = results[index];
                      return TermCard(
                        term: term,
                        highlightQuery: controller.searchQuery,
                        isSaved: controller.isSaved(term.id),
                        isUnderstood: controller.isUnderstood(term.id),
                        needsReview: controller.needsReview(term.id),
                        onToggleSave: () => controller.toggleSaved(term.id),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => TermDetailScreen(
                                term: term,
                                controller: controller,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
        ),
      ),
    );
  }
}
