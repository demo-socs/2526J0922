import 'package:material_ui/material_ui.dart';

import '../models/glossary_term.dart';
import '../theme/app_tokens.dart';

class HomeActionItem {
  const HomeActionItem({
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
}

class QuickAccessGrid extends StatelessWidget {
  const QuickAccessGrid({super.key, required this.items});

  final List<HomeActionItem> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = (constraints.maxWidth - AppTokens.s12) / 2;
        return Wrap(
          spacing: AppTokens.s12,
          runSpacing: AppTokens.s12,
          children: items.map((item) {
            return SizedBox(
              width: cardWidth,
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: item.onTap,
                  child: Padding(
                    padding: const EdgeInsets.all(AppTokens.s16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: item.color.withValues(alpha: 0.13),
                                borderRadius: BorderRadius.circular(AppTokens.r12),
                              ),
                              child: Icon(item.icon, color: item.color, size: 20),
                            ),
                            const Spacer(),
                            Icon(
                              Icons.arrow_outward_rounded,
                              size: 16,
                              color: scheme.onSurfaceVariant.withValues(alpha: 0.65),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppTokens.s12),
                        Text(
                          item.title,
                          style: theme.textTheme.titleSmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.subtitle,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

class AwarenessTipCard extends StatelessWidget {
  const AwarenessTipCard({super.key, required this.tip});

  final String tip;

  static const List<String> dailyTips = [
    'Always keep personal copies of signed agreements, offer letters, and monthly payslips.',
    'It is completely professional to ask for 24–48 hours to read a new work agreement before signing.',
    'Budget your monthly expenses around net (take-home) pay rather than headline gross salary.',
    'Document workplace concerns calmly with dates, messages, and objective facts.',
    'Confirm unused leave payout and equipment return receipts before your last working day.',
  ];

  static String tipForToday() {
    final dayIndex = DateTime.now().difference(DateTime(2026, 1, 1)).inDays.abs();
    return dailyTips[dayIndex % dailyTips.length];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(AppTokens.s16),
      decoration: BoxDecoration(
        color: AppTokens.warning.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppTokens.r18),
        border: Border.all(
          color: AppTokens.warning.withValues(alpha: 0.25),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppTokens.warning.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(AppTokens.r12),
            ),
            child: const Icon(
              Icons.tips_and_updates_rounded,
              color: AppTokens.warning,
              size: 20,
            ),
          ),
          const SizedBox(width: AppTokens.s12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Quick Workplace Tip',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: AppTokens.warning,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  tip,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TopicProgressTile extends StatelessWidget {
  const TopicProgressTile({
    super.key,
    required this.category,
    required this.done,
    required this.total,
    required this.onTap,
  });

  final TermCategory category;
  final int done;
  final int total;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final progress = total == 0 ? 0.0 : (done / total).clamp(0.0, 1.0);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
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
                child: Icon(category.icon, color: category.color, size: 22),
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
                        backgroundColor: category.color.withValues(alpha: 0.12),
                        valueColor: AlwaysStoppedAnimation<Color>(category.color),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
