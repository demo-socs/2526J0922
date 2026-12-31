import 'package:material_ui/material_ui.dart';

import '../models/glossary_term.dart';
import '../providers/learning_controller.dart';
import '../theme/app_tokens.dart';
import '../widgets/term_card.dart';
import 'term_detail_screen.dart';

class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({
    super.key,
    required this.controller,
    this.onBrowseGlossary,
  });

  final LearningController controller;
  final VoidCallback? onBrowseGlossary;

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  TermCategory? _selectedCategory;

  Future<void> _confirmClearAll() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear all bookmarks?'),
        content: const Text(
          'This removes all saved glossary terms from your bookmarks. Your understood and review progress will not change.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Clear all'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await widget.controller.clearAllBookmarks();
      if (!mounted) return;
      setState(() => _selectedCategory = null);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('All bookmarks cleared')),
      );
    }
  }

  Future<void> _removeWithUndo(GlossaryTerm term) async {
    await widget.controller.removeBookmark(term.id);
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Removed "${term.term}" from bookmarks'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => widget.controller.addBookmark(term.id),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final hPad = AppTokens.horizontalPadding(context);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: hPad,
        title: const Text('Bookmarks'),
        actions: [
          ListenableBuilder(
            listenable: controller,
            builder: (context, _) {
              if (controller.savedCount == 0) return const SizedBox.shrink();
              return TextButton.icon(
                onPressed: _confirmClearAll,
                icon: const Icon(Icons.delete_outline_rounded, size: 18),
                label: const Text('Clear'),
              );
            },
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final theme = Theme.of(context);
          final scheme = theme.colorScheme;
          final allSavedCount = controller.savedCount;
          final items = controller.bookmarkedTermsForCategory(_selectedCategory);

          return ResponsiveContent(
            child: Column(
              children: [
                if (allSavedCount > 0) ...[
                  Padding(
                    padding: EdgeInsets.fromLTRB(hPad, AppTokens.s4, hPad, AppTokens.s8),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '$allSavedCount saved ${allSavedCount == 1 ? 'term' : 'terms'} ready to revisit',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 42,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(horizontal: hPad),
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: AppTokens.s8),
                          child: ChoiceChip(
                            label: Text('All ($allSavedCount)'),
                            selected: _selectedCategory == null,
                            onSelected: (_) => setState(() => _selectedCategory = null),
                          ),
                        ),
                        ...TermCategory.values
                            .where((c) => controller.savedCountForCategory(c) > 0)
                            .map((category) {
                          final count = controller.savedCountForCategory(category);
                          return Padding(
                            padding: const EdgeInsets.only(right: AppTokens.s8),
                            child: ChoiceChip(
                              avatar: Icon(
                                category.icon,
                                size: 16,
                                color: category.color,
                              ),
                              label: Text('${category.shortLabel} ($count)'),
                              selected: _selectedCategory == category,
                              onSelected: (_) =>
                                  setState(() => _selectedCategory = category),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppTokens.s8),
                ],
                Expanded(
                  child: items.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(AppTokens.s28),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.bookmark_border_rounded,
                                  size: 52,
                                  color: scheme.onSurfaceVariant.withValues(alpha: 0.55),
                                ),
                                const SizedBox(height: AppTokens.s12),
                                Text(
                                  allSavedCount == 0
                                      ? 'No bookmarks yet'
                                      : 'No bookmarks in this category',
                                  style: theme.textTheme.titleMedium,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  allSavedCount == 0
                                      ? 'Tap the bookmark icon on any glossary term to save it here for quick study.'
                                      : 'Choose another category filter or view all saved bookmarks.',
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(height: AppTokens.s16),
                                if (allSavedCount > 0)
                                  OutlinedButton(
                                    onPressed: () =>
                                        setState(() => _selectedCategory = null),
                                    child: const Text('Show all bookmarks'),
                                  )
                                else if (widget.onBrowseGlossary != null)
                                  FilledButton.tonalIcon(
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                      widget.onBrowseGlossary!();
                                    },
                                    icon: const Icon(Icons.menu_book_rounded),
                                    label: const Text('Browse Glossary'),
                                  ),
                              ],
                            ),
                          ),
                        )
                      : ListView.separated(
                          padding: EdgeInsets.fromLTRB(
                            hPad,
                            AppTokens.s4,
                            hPad,
                            AppTokens.s24,
                          ),
                          itemCount: items.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: AppTokens.s12),
                          itemBuilder: (context, index) {
                            final term = items[index];
                            return TermCard(
                              term: term,
                              isSaved: true,
                              isUnderstood: controller.isUnderstood(term.id),
                              needsReview: controller.needsReview(term.id),
                              onToggleSave: () => _removeWithUndo(term),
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
          );
        },
      ),
    );
  }
}
