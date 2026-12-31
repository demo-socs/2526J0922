import 'package:material_ui/material_ui.dart';

import '../models/glossary_term.dart';
import '../providers/learning_controller.dart';
import '../services/glossary_data.dart';
import '../theme/app_tokens.dart';
import '../widgets/progress_summary_card.dart';
import 'term_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.controller,
    required this.onOpenGlossary,
    required this.onOpenPractice,
    required this.onOpenSaved,
    required this.onOpenGuides,
  });

  final LearningController controller;
  final VoidCallback onOpenGlossary;
  final VoidCallback onOpenPractice;
  final VoidCallback onOpenSaved;
  final VoidCallback onOpenGuides;

  IconData _themeIcon(ThemeMode mode) => switch (mode) {
        ThemeMode.light => Icons.light_mode_rounded,
        ThemeMode.dark => Icons.dark_mode_rounded,
        ThemeMode.system => Icons.brightness_auto_rounded,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final spotlight = controller.termOfTheDay;
    final hPad = AppTokens.horizontalPadding(context);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: hPad,
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: scheme.primary,
                borderRadius: BorderRadius.circular(AppTokens.r12),
              ),
              child: const Icon(
                Icons.menu_book_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: AppTokens.s12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'WorkTerms',
                    style: theme.textTheme.titleLarge,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    'Work agreement glossary & rights guide',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppTokens.s8),
            child: IconButton(
              tooltip: 'Switch theme (${controller.themeMode.name})',
              onPressed: controller.cycleThemeMode,
              icon: Icon(_themeIcon(controller.themeMode)),
            ),
          ),
        ],
      ),
      body: ResponsiveContent(
        child: ListView(
          padding: EdgeInsets.fromLTRB(hPad, AppTokens.s8, hPad, AppTokens.s28),
          children: [
            ProgressSummaryCard(
              understoodCount: controller.understoodCount,
              totalTerms: controller.totalTerms,
              savedCount: controller.savedCount,
              reviewCount: controller.reviewCount,
              bestQuizPercent: controller.bestQuizPercent,
            ),
            const SizedBox(height: AppTokens.s24),
            _SectionHeading(
              title: 'Where to Begin',
              subtitle: 'Pick a quick way to explore',
            ),
            const SizedBox(height: AppTokens.s12),
            LayoutBuilder(
              builder: (context, constraints) {
                final cardWidth = (constraints.maxWidth - AppTokens.s12) / 2;
                return Wrap(
                  spacing: AppTokens.s12,
                  runSpacing: AppTokens.s12,
                  children: [
                    SizedBox(
                      width: cardWidth,
                      child: _QuickActionCard(
                        icon: Icons.menu_book_rounded,
                        title: 'Browse Glossary',
                        subtitle: '${controller.totalTerms} plain terms',
                        color: AppTokens.brand,
                        onTap: () {
                          controller.clearGlossaryFilters();
                          onOpenGlossary();
                        },
                      ),
                    ),
                    SizedBox(
                      width: cardWidth,
                      child: _QuickActionCard(
                        icon: Icons.quiz_rounded,
                        title: 'Check Knowledge',
                        subtitle: 'Quiz & flashcards',
                        color: AppTokens.accent,
                        onTap: onOpenPractice,
                      ),
                    ),
                    SizedBox(
                      width: cardWidth,
                      child: _QuickActionCard(
                        icon: Icons.checklist_rounded,
                        title: 'Read Guides',
                        subtitle: 'Action checklists',
                        color: AppTokens.info,
                        onTap: onOpenGuides,
                      ),
                    ),
                    SizedBox(
                      width: cardWidth,
                      child: _QuickActionCard(
                        icon: Icons.bookmark_rounded,
                        title: 'Saved Items',
                        subtitle: '${controller.savedCount} bookmarked',
                        color: AppTokens.success,
                        onTap: onOpenSaved,
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: AppTokens.s24),
            _SectionHeading(title: 'Term of the Day'),
            const SizedBox(height: AppTokens.s12),
            Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => TermDetailScreen(
                        term: spotlight,
                        controller: controller,
                      ),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(AppTokens.s16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: spotlight.category.color.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(AppTokens.pill),
                            ),
                            child: Text(
                              spotlight.category.label,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: spotlight.category.color,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            'Read term',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: scheme.primary,
                            ),
                          ),
                          const SizedBox(width: 2),
                          Icon(
                            Icons.arrow_forward_rounded,
                            size: 16,
                            color: scheme.primary,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppTokens.s12),
                      Text(
                        spotlight.term,
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        spotlight.shortDefinition,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppTokens.s24),
            _SectionHeading(
              title: 'Explore by Topic',
              subtitle: 'Track mastery across key agreement areas',
            ),
            const SizedBox(height: AppTokens.s12),
            ...TermCategory.values.map((category) {
              final total = GlossaryData.termsForCategory(category).length;
              final done = controller.understoodCountForCategory(category);
              final progress = total == 0 ? 0.0 : done / total;

              return Padding(
                padding: const EdgeInsets.only(bottom: AppTokens.s10),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () {
                      controller.selectCategory(category);
                      controller.setFilterMode(TermFilterMode.all);
                      onOpenGlossary();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(AppTokens.s16),
                      child: Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: category.color.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(AppTokens.r14),
                            ),
                            child: Icon(
                              category.icon,
                              color: category.color,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: AppTokens.s12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        category.label,
                                        style: theme.textTheme.titleSmall,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    const SizedBox(width: AppTokens.s8),
                                    Text(
                                      '$done/$total',
                                      style: theme.textTheme.labelMedium?.copyWith(
                                        color: category.color,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  category.description,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: AppTokens.s8),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(AppTokens.pill),
                                  child: LinearProgressIndicator(
                                    value: progress,
                                    minHeight: 5,
                                    backgroundColor:
                                        category.color.withValues(alpha: 0.12),
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      category.color,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title, this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.textTheme.titleMedium),
        if (subtitle != null) ...[
          const SizedBox(height: 2),
          Text(
            subtitle!,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.s16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(AppTokens.r12),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(height: AppTokens.s12),
              Text(
                title,
                style: theme.textTheme.titleSmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
