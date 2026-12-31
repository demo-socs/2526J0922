import 'package:material_ui/material_ui.dart';

import '../models/glossary_term.dart';
import '../providers/auth_controller.dart';
import '../providers/learning_controller.dart';
import '../services/glossary_data.dart';
import '../theme/app_tokens.dart';
import '../widgets/home_info_cards.dart';
import '../widgets/progress_summary_card.dart';
import '../widgets/term_card.dart';
import 'bookmarks_screen.dart';
import 'category_detail_screen.dart';
import 'login_screen.dart';
import 'term_detail_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.controller,
    this.authController,
    this.onOpenGlossary,
    this.onOpenSaved,
  });

  final LearningController controller;
  final AuthController? authController;
  final VoidCallback? onOpenGlossary;
  final VoidCallback? onOpenSaved;

  @override
  Widget build(BuildContext context) {
    final hPad = AppTokens.horizontalPadding(context);
    final listenables = <Listenable>[
      controller,
      ?authController,
    ];

    return Scaffold(
      appBar: AppBar(
        titleSpacing: hPad,
        title: const Text('Dashboard'),
      ),
      body: ListenableBuilder(
        listenable: Listenable.merge(listenables),
        builder: (context, _) {
          final theme = Theme.of(context);
          final scheme = theme.colorScheme;
          final user = authController?.currentUser;
          final recentTerms = controller.recentlyViewedTerms;
          final bookmarks = controller.bookmarkedTerms;
          final totalChecklist = controller.totalChecklistItems;
          final doneChecklist = controller.completedChecklistCount;
          final checklistProgress =
              totalChecklist == 0 ? 0.0 : (doneChecklist / totalChecklist).clamp(0.0, 1.0);

          return ResponsiveContent(
            child: ListView(
              padding: EdgeInsets.fromLTRB(hPad, AppTokens.s8, hPad, AppTokens.s28),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppTokens.s16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: scheme.primaryContainer,
                          child: user != null
                              ? Text(
                                  user.name.trim()[0].toUpperCase(),
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: scheme.onPrimaryContainer,
                                  ),
                                )
                              : Icon(
                                  Icons.person_outline_rounded,
                                  color: scheme.onPrimaryContainer,
                                ),
                        ),
                        const SizedBox(width: AppTokens.s12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                user != null ? user.name : 'Learner Profile',
                                style: theme.textTheme.titleMedium,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                user != null
                                    ? user.email
                                    : 'Sign in to personalize your dashboard',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        if (authController != null && user == null)
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) =>
                                      LoginScreen(authController: authController!),
                                ),
                              );
                            },
                            child: const Text('Sign In'),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppTokens.s16),
                ProgressSummaryCard(
                  understoodCount: controller.understoodCount,
                  totalTerms: controller.totalTerms,
                  savedCount: controller.savedCount,
                  reviewCount: controller.reviewCount,
                  bestQuizPercent: controller.bestQuizPercent,
                ),
                const SizedBox(height: AppTokens.s12),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppTokens.s16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.checklist_rounded,
                              size: 18,
                              color: AppTokens.info,
                            ),
                            const SizedBox(width: AppTokens.s8),
                            Expanded(
                              child: Text(
                                'Checklist Progress',
                                style: theme.textTheme.titleSmall,
                              ),
                            ),
                            Text(
                              '$doneChecklist/$totalChecklist',
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: AppTokens.info,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppTokens.s10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(AppTokens.pill),
                          child: LinearProgressIndicator(
                            value: checklistProgress,
                            minHeight: 6,
                            backgroundColor: AppTokens.info.withValues(alpha: 0.14),
                            valueColor: const AlwaysStoppedAnimation<Color>(AppTokens.info),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppTokens.s24),
                Text('Legal Categories', style: theme.textTheme.titleMedium),
                const SizedBox(height: AppTokens.s10),
                ...TermCategory.values.map((category) {
                  final total = GlossaryData.termsForCategory(category).length;
                  final done = controller.understoodCountForCategory(category);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: AppTokens.s10),
                    child: TopicProgressTile(
                      category: category,
                      done: done,
                      total: total,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => CategoryDetailScreen(
                              category: category,
                              controller: controller,
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }),
                const SizedBox(height: AppTokens.s20),
                Text('Recently Viewed Terms', style: theme.textTheme.titleMedium),
                const SizedBox(height: AppTokens.s10),
                if (recentTerms.isEmpty)
                  _EmptyDashboardCard(
                    icon: Icons.history_rounded,
                    title: 'No recently viewed terms yet',
                    subtitle: 'Open any glossary term and it will appear here for quick review.',
                  )
                else
                  SizedBox(
                    height: 118,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: recentTerms.length,
                      separatorBuilder: (_, _) => const SizedBox(width: AppTokens.s10),
                      itemBuilder: (context, index) {
                        final term = recentTerms[index];
                        return SizedBox(
                          width: 210,
                          child: Card(
                            clipBehavior: Clip.antiAlias,
                            child: InkWell(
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
                              child: Padding(
                                padding: const EdgeInsets.all(AppTokens.s12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          term.category.icon,
                                          size: 16,
                                          color: term.category.color,
                                        ),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: Text(
                                            term.category.shortLabel,
                                            style: theme.textTheme.labelSmall?.copyWith(
                                              color: term.category.color,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: AppTokens.s8),
                                    Text(
                                      term.term,
                                      style: theme.textTheme.titleSmall,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Expanded(
                                      child: Text(
                                        term.shortDefinition,
                                        style: theme.textTheme.bodySmall?.copyWith(
                                          color: scheme.onSurfaceVariant,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                const SizedBox(height: AppTokens.s24),
                Row(
                  children: [
                    Expanded(
                      child: Text('Bookmarks', style: theme.textTheme.titleMedium),
                    ),
                    if (bookmarks.isNotEmpty)
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => BookmarksScreen(
                                controller: controller,
                                onBrowseGlossary: onOpenGlossary,
                              ),
                            ),
                          );
                        },
                        child: Text('View all (${bookmarks.length})'),
                      ),
                  ],
                ),
                const SizedBox(height: AppTokens.s8),
                if (bookmarks.isEmpty)
                  _EmptyDashboardCard(
                    icon: Icons.bookmark_border_rounded,
                    title: 'No bookmarks saved yet',
                    subtitle: 'Bookmark important work terms to keep them handy on your dashboard.',
                  )
                else
                  ...bookmarks.take(4).map(
                    (term) => Padding(
                      padding: const EdgeInsets.only(bottom: AppTokens.s10),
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

class _EmptyDashboardCard extends StatelessWidget {
  const _EmptyDashboardCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.s16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHighest.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(AppTokens.r12),
              ),
              child: Icon(icon, color: scheme.onSurfaceVariant, size: 20),
            ),
            const SizedBox(width: AppTokens.s12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: theme.textTheme.titleSmall),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
