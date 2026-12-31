import 'package:material_ui/material_ui.dart';

import '../models/glossary_term.dart';
import '../providers/learning_controller.dart';
import '../services/glossary_data.dart';
import '../theme/app_theme.dart';
import '../theme/app_tokens.dart';

class TermDetailScreen extends StatefulWidget {
  const TermDetailScreen({
    super.key,
    required this.term,
    required this.controller,
  });

  final GlossaryTerm term;
  final LearningController controller;

  @override
  State<TermDetailScreen> createState() => _TermDetailScreenState();
}

class _TermDetailScreenState extends State<TermDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.controller.recordTermViewed(widget.term.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final term = widget.term;
    final controller = widget.controller;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final theme = Theme.of(context);
        final scheme = theme.colorScheme;
        final isSaved = controller.isSaved(term.id);
        final isUnderstood = controller.isUnderstood(term.id);
        final needsReview = controller.needsReview(term.id);
        final related = term.relatedTermIds
            .map(GlossaryData.findById)
            .whereType<GlossaryTerm>()
            .toList();

        return Scaffold(
          appBar: AppBar(
            title: Text(term.category.shortLabel),
            actions: [
              IconButton(
                tooltip: isSaved ? 'Remove from saved' : 'Save term',
                onPressed: () => controller.toggleSaved(term.id),
                icon: Icon(
                  isSaved ? Icons.bookmark : Icons.bookmark_border,
                  color: isSaved ? scheme.primary : null,
                ),
              ),
            ],
          ),
          body: ResponsiveContent(
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                AppTokens.horizontalPadding(context),
                AppTokens.s8,
                AppTokens.horizontalPadding(context),
                AppTokens.s28,
              ),
              children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: term.category.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: term.category.color.withValues(alpha: 0.25),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(term.category.icon, color: term.category.color, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          term.category.label,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: term.category.color,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                          decoration: BoxDecoration(
                            color: scheme.surface,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            term.difficulty.label,
                            style: theme.textTheme.labelSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      term.term,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      term.shortDefinition,
                      style: theme.textTheme.bodyLarge?.copyWith(height: 1.45),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                    Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: () => controller.markUnderstood(term.id),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 48),
                        backgroundColor: isUnderstood
                            ? AppTheme.success.withValues(alpha: 0.18)
                            : null,
                        foregroundColor: isUnderstood ? AppTheme.success : null,
                      ),
                      icon: Icon(
                        isUnderstood ? Icons.check_circle_rounded : Icons.check_circle_outline_rounded,
                        size: 18,
                      ),
                      label: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(isUnderstood ? 'Understood' : 'Mark Understood'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: () => controller.markNeedsReview(term.id),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 48),
                        backgroundColor: needsReview
                            ? AppTheme.warning.withValues(alpha: 0.2)
                            : null,
                        foregroundColor: needsReview ? AppTheme.warning : null,
                      ),
                      icon: Icon(
                        needsReview ? Icons.replay_rounded : Icons.replay_outlined,
                        size: 18,
                      ),
                      label: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(needsReview ? 'In Review' : 'Needs Review'),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _DetailSection(
                icon: Icons.info_outline,
                title: 'Plain-Language Explanation',
                color: scheme.primary,
                child: Text(
                  term.detailedExplanation,
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.55),
                ),
              ),
              const SizedBox(height: 14),
              _DetailSection(
                icon: Icons.lightbulb_outline,
                title: 'Real-World Example',
                color: const Color(0xFF5B5FC7),
                child: Text(
                  term.exampleScenario,
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.55),
                ),
              ),
              const SizedBox(height: 14),
              _BulletSection(
                icon: Icons.verified_user_outlined,
                title: 'Your Rights',
                color: AppTheme.success,
                items: term.employeeRights,
              ),
              const SizedBox(height: 14),
              _BulletSection(
                icon: Icons.task_alt_outlined,
                title: 'Your Responsibilities',
                color: scheme.primary,
                items: term.employeeResponsibilities,
              ),
              const SizedBox(height: 14),
              _BulletSection(
                icon: Icons.tips_and_updates_outlined,
                title: 'Practical Guidance',
                color: AppTheme.warning,
                items: term.practicalGuidance,
              ),
              if (related.isNotEmpty) ...[
                const SizedBox(height: 20),
                Text(
                  'Related Terms',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: related.map((rel) {
                    return ActionChip(
                      avatar: Icon(rel.category.icon, size: 16, color: rel.category.color),
                      label: Text(rel.term),
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (_) => TermDetailScreen(
                              term: rel,
                              controller: controller,
                            ),
                          ),
                        );
                      },
                    );
                  }).toList(),
                ),
              ],
            ],
            ),
          ),
        );
      },
    );
  }
}

class _DetailSection extends StatelessWidget {
  const _DetailSection({
    required this.icon,
    required this.title,
    required this.color,
    required this.child,
  });

  final IconData icon;
  final String title;
  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(height: 10),
            child,
          ],
        ),
      ),
    );
  }
}

class _BulletSection extends StatelessWidget {
  const _BulletSection({
    required this.icon,
    required this.title,
    required this.color,
    required this.items,
  });

  final IconData icon;
  final String title;
  final Color color;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return _DetailSection(
      icon: icon,
      title: title,
      color: color,
      child: Column(
        children: items
            .map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 7),
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        item,
                        style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
