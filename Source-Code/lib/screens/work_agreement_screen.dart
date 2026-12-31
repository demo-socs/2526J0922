import 'package:material_ui/material_ui.dart';

import '../models/glossary_term.dart';
import '../providers/learning_controller.dart';
import '../services/glossary_data.dart';
import '../services/work_agreement_data.dart';
import '../theme/app_tokens.dart';
import 'term_detail_screen.dart';

class WorkAgreementScreen extends StatelessWidget {
  const WorkAgreementScreen({super.key, required this.controller});

  final LearningController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final hPad = AppTokens.horizontalPadding(context);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: hPad,
        title: const Text(
          'Work Agreement Guide',
          overflow: TextOverflow.ellipsis,
        ),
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
                      Icon(Icons.description_rounded, color: scheme.primary, size: 22),
                      const SizedBox(width: AppTokens.s8),
                      Expanded(
                        child: Text(
                          'Read Key Clauses Before Signing',
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTokens.s8),
                  Text(
                    'Explore common employment agreement terms with sample contract wording, plain-language translations, checks to run, and red flags to spot early.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTokens.s16),
            ...WorkAgreementData.clauses.asMap().entries.map((entry) {
              final index = entry.key;
              final clause = entry.value;
              final relatedTerms = clause.relatedTermIds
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
                        color: clause.color.withValues(alpha: 0.13),
                        borderRadius: BorderRadius.circular(AppTokens.r14),
                      ),
                      child: Icon(clause.icon, color: clause.color, size: 22),
                    ),
                    title: Text(clause.title, style: theme.textTheme.titleMedium),
                    subtitle: Text(
                      clause.subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(AppTokens.s12),
                        decoration: BoxDecoration(
                          color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(AppTokens.r12),
                          border: Border(
                            left: BorderSide(color: clause.color, width: 3.5),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Sample Clause',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: clause.color,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              clause.sampleWording,
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontStyle: FontStyle.italic,
                                color: scheme.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppTokens.s12),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'What It Means',
                          style: theme.textTheme.titleSmall,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          clause.plainMeaning,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppTokens.s12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(AppTokens.s12),
                        decoration: BoxDecoration(
                          color: AppTokens.success.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(AppTokens.r14),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.check_circle_outline_rounded,
                                  size: 17,
                                  color: AppTokens.success,
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    'What to Check Before Signing',
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      color: AppTokens.success,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppTokens.s8),
                            ...clause.whatToCheck.map(
                              (item) => Padding(
                                padding: const EdgeInsets.only(bottom: 6),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      margin: const EdgeInsets.only(top: 7),
                                      width: 5,
                                      height: 5,
                                      decoration: const BoxDecoration(
                                        color: AppTokens.success,
                                        shape: BoxShape.circle,
                                      ),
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
                      ),
                      const SizedBox(height: AppTokens.s10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(AppTokens.s12),
                        decoration: BoxDecoration(
                          color: scheme.error.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(AppTokens.r14),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.flag_outlined,
                              size: 18,
                              color: scheme.error,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Red Flag: ${clause.redFlag}',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: scheme.onSurface,
                                ),
                              ),
                            ),
                          ],
                        ),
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
                'Sample wording is for learning only and is not legal advice. Always review agreements against local labor laws.',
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
