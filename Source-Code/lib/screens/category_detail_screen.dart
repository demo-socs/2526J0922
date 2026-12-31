import 'package:material_ui/material_ui.dart';

import '../models/glossary_term.dart';
import '../providers/learning_controller.dart';
import '../services/glossary_data.dart';
import '../theme/app_tokens.dart';
import '../widgets/term_card.dart';
import 'term_detail_screen.dart';

class CategoryDetailScreen extends StatefulWidget {
  const CategoryDetailScreen({
    super.key,
    required this.category,
    required this.controller,
  });

  final TermCategory category;
  final LearningController controller;

  @override
  State<CategoryDetailScreen> createState() => _CategoryDetailScreenState();
}

class _CategoryDetailScreenState extends State<CategoryDetailScreen> {
  TermFilterMode _statusFilter = TermFilterMode.all;

  @override
  Widget build(BuildContext context) {
    final category = widget.category;
    final controller = widget.controller;
    final hPad = AppTokens.horizontalPadding(context);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: hPad,
        title: Text(category.label),
      ),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final theme = Theme.of(context);
          final scheme = theme.colorScheme;
          final allTerms = GlossaryData.termsForCategory(category);
          final done = controller.understoodCountForCategory(category);
          final progress = allTerms.isEmpty ? 0.0 : (done / allTerms.length).clamp(0.0, 1.0);

          final filtered = allTerms.where((term) {
            return switch (_statusFilter) {
              TermFilterMode.all => true,
              TermFilterMode.saved => controller.isSaved(term.id),
              TermFilterMode.understood => controller.isUnderstood(term.id),
              TermFilterMode.needsReview => controller.needsReview(term.id),
            };
          }).toList();

          return ResponsiveContent(
            child: ListView(
              padding: EdgeInsets.fromLTRB(hPad, AppTokens.s8, hPad, AppTokens.s28),
              children: [
                Container(
                  padding: const EdgeInsets.all(AppTokens.s20),
                  decoration: BoxDecoration(
                    color: category.color.withValues(alpha: 0.11),
                    borderRadius: BorderRadius.circular(AppTokens.r22),
                    border: Border.all(
                      color: category.color.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: category.color.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(AppTokens.r14),
                            ),
                            child: Icon(category.icon, color: category.color, size: 22),
                          ),
                          const SizedBox(width: AppTokens.s12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(category.label, style: theme.textTheme.titleLarge),
                                Text(
                                  '${allTerms.length} terms  •  $done understood',
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    color: category.color,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppTokens.s12),
                      Text(
                        category.overview,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: AppTokens.s12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(AppTokens.pill),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 6,
                          backgroundColor: category.color.withValues(alpha: 0.16),
                          valueColor: AlwaysStoppedAnimation<Color>(category.color),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppTokens.s16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppTokens.s16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.lightbulb_outline_rounded,
                              size: 18,
                              color: category.color,
                            ),
                            const SizedBox(width: AppTokens.s8),
                            Text(
                              'Key Things to Know',
                              style: theme.textTheme.titleSmall,
                            ),
                          ],
                        ),
                        const SizedBox(height: AppTokens.s10),
                        ...category.keyPoints.map(
                          (point) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(top: 7),
                                  width: 6,
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: category.color,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    point,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppTokens.s20),
                Text('Related Terms', style: theme.textTheme.titleMedium),
                const SizedBox(height: AppTokens.s10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: TermFilterMode.values.map((mode) {
                      return Padding(
                        padding: const EdgeInsets.only(right: AppTokens.s8),
                        child: ChoiceChip(
                          label: Text(mode.label),
                          selected: _statusFilter == mode,
                          onSelected: (_) => setState(() => _statusFilter = mode),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: AppTokens.s12),
                if (filtered.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppTokens.s20),
                      child: Column(
                        children: [
                          Icon(
                            Icons.filter_list_off_rounded,
                            size: 36,
                            color: scheme.onSurfaceVariant.withValues(alpha: 0.6),
                          ),
                          const SizedBox(height: AppTokens.s8),
                          Text(
                            'No terms match "${_statusFilter.label}" in this category.',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: AppTokens.s10),
                          TextButton(
                            onPressed: () =>
                                setState(() => _statusFilter = TermFilterMode.all),
                            child: const Text('Show all category terms'),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  ...filtered.map(
                    (term) => Padding(
                      padding: const EdgeInsets.only(bottom: AppTokens.s12),
                      child: TermCard(
                        term: term,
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
                      ),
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
