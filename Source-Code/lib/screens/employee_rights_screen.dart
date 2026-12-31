import 'package:material_ui/material_ui.dart';

import '../models/glossary_term.dart';
import '../providers/learning_controller.dart';
import '../services/employee_rights_data.dart';
import '../services/glossary_data.dart';
import '../theme/app_tokens.dart';
import 'term_detail_screen.dart';

class EmployeeRightsScreen extends StatelessWidget {
  const EmployeeRightsScreen({super.key, required this.controller});

  final LearningController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final hPad = AppTokens.horizontalPadding(context);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: hPad,
        title: const Text('Employee Rights'),
      ),
      body: ResponsiveContent(
        child: ListView(
          padding: EdgeInsets.fromLTRB(hPad, AppTokens.s8, hPad, AppTokens.s28),
          children: [
            Container(
              padding: const EdgeInsets.all(AppTokens.s20),
              decoration: BoxDecoration(
                color: scheme.primaryContainer.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(AppTokens.r22),
                border: Border.all(
                  color: scheme.primary.withValues(alpha: 0.16),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.shield_rounded, color: scheme.primary, size: 22),
                      const SizedBox(width: AppTokens.s8),
                      Expanded(
                        child: Text(
                          'Know Your Core Protections',
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTokens.s8),
                  Text(
                    'Understand your everyday rights covering salary, working hours, leave entitlements, and safe, fair workplace treatment.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTokens.s16),
            ...EmployeeRightsData.topics.asMap().entries.map((entry) {
              final index = entry.key;
              final topic = entry.value;
              final relatedTerms = topic.relatedTermIds
                  .map(GlossaryData.findById)
                  .whereType<GlossaryTerm>()
                  .toList();

              return Padding(
                padding: const EdgeInsets.only(bottom: AppTokens.s12),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: ExpansionTile(
                    initiallyExpanded: index == 0,
                    tilePadding: const EdgeInsets.symmetric(
                      horizontal: AppTokens.s16,
                      vertical: AppTokens.s8,
                    ),
                    childrenPadding: const EdgeInsets.fromLTRB(
                      AppTokens.s16,
                      0,
                      AppTokens.s16,
                      AppTokens.s16,
                    ),
                    leading: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: topic.color.withValues(alpha: 0.13),
                        borderRadius: BorderRadius.circular(AppTokens.r14),
                      ),
                      child: Icon(topic.icon, color: topic.color, size: 22),
                    ),
                    title: Text(topic.title, style: theme.textTheme.titleMedium),
                    subtitle: Text(
                      topic.subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          topic.summary,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                      const SizedBox(height: AppTokens.s12),
                      _RightsBulletBlock(
                        icon: Icons.check_circle_outline_rounded,
                        title: 'Your Key Rights',
                        color: AppTokens.success,
                        items: topic.yourRights,
                      ),
                      const SizedBox(height: AppTokens.s12),
                      _RightsBulletBlock(
                        icon: Icons.warning_amber_rounded,
                        title: 'Watch Out For',
                        color: AppTokens.warning,
                        items: topic.watchOutFor,
                      ),
                      const SizedBox(height: AppTokens.s12),
                      _RightsBulletBlock(
                        icon: Icons.task_alt_rounded,
                        title: 'What You Can Do',
                        color: topic.color,
                        items: topic.whatToDo,
                      ),
                      if (relatedTerms.isNotEmpty) ...[
                        const SizedBox(height: AppTokens.s12),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Related Glossary Terms',
                            style: theme.textTheme.labelLarge,
                          ),
                        ),
                        const SizedBox(height: AppTokens.s8),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Wrap(
                            spacing: AppTokens.s8,
                            runSpacing: AppTokens.s8,
                            children: relatedTerms.map((term) {
                              return ActionChip(
                                avatar: Icon(
                                  term.category.icon,
                                  size: 15,
                                  color: term.category.color,
                                ),
                                label: Text(term.term),
                                onPressed: () {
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
                            }).toList(),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: AppTokens.s8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppTokens.s8),
              child: Text(
                'General educational awareness only — exact entitlements depend on local employment laws and your signed contract.',
                textAlign: TextAlign.center,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RightsBulletBlock extends StatelessWidget {
  const _RightsBulletBlock({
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
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppTokens.s12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppTokens.r14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 17, color: color),
              const SizedBox(width: 6),
              Text(
                title,
                style: theme.textTheme.titleSmall?.copyWith(color: color),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.s8),
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 7),
                    width: 5,
                    height: 5,
                    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(item, style: theme.textTheme.bodySmall),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
