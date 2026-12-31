import 'package:material_ui/material_ui.dart';

import '../models/glossary_term.dart';
import '../providers/auth_controller.dart';
import '../providers/learning_controller.dart';
import '../services/glossary_data.dart';
import '../theme/app_tokens.dart';
import '../widgets/home_info_cards.dart';
import '../widgets/progress_summary_card.dart';
import '../widgets/welcome_banner.dart';
import 'category_detail_screen.dart';
import 'dashboard_screen.dart';
import 'employee_responsibilities_screen.dart';
import 'employee_rights_screen.dart';
import 'login_screen.dart';
import 'practical_scenarios_screen.dart';
import 'term_detail_screen.dart';
import 'work_agreement_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.controller,
    this.authController,
    required this.onOpenGlossary,
    required this.onOpenPractice,
    required this.onOpenSaved,
    required this.onOpenGuides,
  });

  final LearningController controller;
  final AuthController? authController;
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

    final quickActions = [
      HomeActionItem(
        icon: Icons.menu_book_rounded,
        title: 'Browse Glossary',
        subtitle: '${controller.totalTerms} plain terms',
        color: AppTokens.brand,
        onTap: () {
          controller.clearGlossaryFilters();
          onOpenGlossary();
        },
      ),
      HomeActionItem(
        icon: Icons.quiz_rounded,
        title: 'Check Knowledge',
        subtitle: 'Quiz & flashcards',
        color: AppTokens.accent,
        onTap: onOpenPractice,
      ),
      HomeActionItem(
        icon: Icons.checklist_rounded,
        title: 'Read Guides',
        subtitle: 'Action checklists',
        color: AppTokens.info,
        onTap: onOpenGuides,
      ),
      HomeActionItem(
        icon: Icons.bookmark_rounded,
        title: 'Saved Items',
        subtitle: '${controller.savedCount} bookmarked',
        color: AppTokens.success,
        onTap: onOpenSaved,
      ),
    ];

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
          IconButton(
            tooltip: 'Open dashboard',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => DashboardScreen(
                    controller: controller,
                    authController: authController,
                    onOpenGlossary: onOpenGlossary,
                    onOpenSaved: onOpenSaved,
                  ),
                ),
              );
            },
            icon: const Icon(Icons.dashboard_rounded),
          ),
          if (authController != null)
            IconButton(
              tooltip: authController!.isSignedIn
                  ? 'Account (${authController!.currentUser!.name})'
                  : 'Sign in or register',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => LoginScreen(authController: authController!),
                  ),
                );
              },
              icon: Icon(
                authController!.isSignedIn
                    ? Icons.account_circle_rounded
                    : Icons.login_rounded,
              ),
            ),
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
            WelcomeBanner(
              understoodCount: controller.understoodCount,
              totalTerms: controller.totalTerms,
              onPrimaryAction: () {
                controller.clearGlossaryFilters();
                onOpenGlossary();
              },
            ),
            const SizedBox(height: AppTokens.s16),
            ProgressSummaryCard(
              understoodCount: controller.understoodCount,
              totalTerms: controller.totalTerms,
              savedCount: controller.savedCount,
              reviewCount: controller.reviewCount,
              bestQuizPercent: controller.bestQuizPercent,
            ),
            const SizedBox(height: AppTokens.s24),
            const _SectionHeading(
              title: 'Quick Actions',
              subtitle: 'Navigate directly to core tools',
            ),
            const SizedBox(height: AppTokens.s12),
            QuickAccessGrid(items: quickActions),
            const SizedBox(height: AppTokens.s24),
            const _SectionHeading(title: 'Term of the Day'),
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
                          const SizedBox(width: AppTokens.s8),
                          Text(
                            spotlight.difficulty.label,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          const Spacer(),
                          Icon(
                            Icons.arrow_forward_rounded,
                            size: 18,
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
            const SizedBox(height: AppTokens.s16),
            AwarenessTipCard(tip: AwarenessTipCard.tipForToday()),
            const SizedBox(height: AppTokens.s12),
            Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => EmployeeRightsScreen(controller: controller),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(AppTokens.s16),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: AppTokens.accent.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(AppTokens.r12),
                        ),
                        child: const Icon(
                          Icons.verified_user_rounded,
                          color: AppTokens.accent,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: AppTokens.s12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Employee Rights Guide', style: theme.textTheme.titleSmall),
                            const SizedBox(height: 2),
                            Text(
                              'Salary, working hours, leave & workplace safety',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppTokens.s12),
            Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => EmployeeResponsibilitiesScreen(
                        controller: controller,
                      ),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(AppTokens.s16),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: AppTokens.info.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(AppTokens.r12),
                        ),
                        child: const Icon(
                          Icons.handshake_rounded,
                          color: AppTokens.info,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: AppTokens.s12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Employee Responsibilities',
                              style: theme.textTheme.titleSmall,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Duties, discipline, attendance & real examples',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppTokens.s12),
            Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => WorkAgreementScreen(controller: controller),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(AppTokens.s16),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: AppTokens.brand.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(AppTokens.r12),
                        ),
                        child: const Icon(
                          Icons.description_rounded,
                          color: AppTokens.brand,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: AppTokens.s12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Work Agreement Learning',
                              style: theme.textTheme.titleSmall,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Key contract clauses, sample wording & red flags',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppTokens.s12),
            Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          PracticalScenariosScreen(controller: controller),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(AppTokens.s16),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: AppTokens.success.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(AppTokens.r12),
                        ),
                        child: const Icon(
                          Icons.groups_rounded,
                          color: AppTokens.success,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: AppTokens.s12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Practical Scenarios',
                              style: theme.textTheme.titleSmall,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Employee & employer workplace examples',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppTokens.s24),
            const _SectionHeading(
              title: 'Explore by Topic',
              subtitle: 'Track mastery across key agreement areas',
            ),
            const SizedBox(height: AppTokens.s12),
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
            const SizedBox(height: AppTokens.s8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppTokens.s8),
              child: Text(
                'Educational awareness resource only — always verify local labor laws or seek qualified advice for specific disputes.',
                textAlign: TextAlign.center,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: scheme.onSurfaceVariant.withValues(alpha: 0.8),
                ),
              ),
            ),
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
