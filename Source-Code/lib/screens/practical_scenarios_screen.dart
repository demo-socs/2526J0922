import 'package:material_ui/material_ui.dart';

import '../providers/learning_controller.dart';
import '../services/glossary_data.dart';
import '../services/practical_scenarios_data.dart';
import '../theme/app_tokens.dart';
import 'term_detail_screen.dart';

class PracticalScenariosScreen extends StatefulWidget {
  const PracticalScenariosScreen({super.key, required this.controller});

  final LearningController controller;

  @override
  State<PracticalScenariosScreen> createState() => _PracticalScenariosScreenState();
}

class _PracticalScenariosScreenState extends State<PracticalScenariosScreen> {
  ScenarioPerspective? _selectedPerspective;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final hPad = AppTokens.horizontalPadding(context);
    final items = PracticalScenariosData.forPerspective(_selectedPerspective);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: hPad,
        title: const Text(
          'Practical Scenarios',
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
                      Icon(Icons.groups_rounded, color: scheme.primary, size: 22),
                      const SizedBox(width: AppTokens.s8),
                      Expanded(
                        child: Text(
                          'See Both Sides in Action',
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTokens.s8),
                  Text(
                    'Understand workplace legal terms through real-life situations from both employee and employer perspectives.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTokens.s12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: AppTokens.s8),
                    child: ChoiceChip(
                      label: Text('All (${PracticalScenariosData.scenarios.length})'),
                      selected: _selectedPerspective == null,
                      onSelected: (_) => setState(() => _selectedPerspective = null),
                    ),
                  ),
                  ...ScenarioPerspective.values.map((perspective) {
                    final count =
                        PracticalScenariosData.forPerspective(perspective).length;
                    return Padding(
                      padding: const EdgeInsets.only(right: AppTokens.s8),
                      child: ChoiceChip(
                        avatar: Icon(
                          perspective.icon,
                          size: 16,
                          color: perspective.color,
                        ),
                        label: Text('${perspective.label} ($count)'),
                        selected: _selectedPerspective == perspective,
                        onSelected: (_) =>
                            setState(() => _selectedPerspective = perspective),
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: AppTokens.s16),
            ...items.map((scenario) {
              final linkedTerm = GlossaryData.findById(scenario.termId);
              final pColor = scenario.perspective.color;

              return Padding(
                padding: const EdgeInsets.only(bottom: AppTokens.s12),
                child: Card(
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
                                color: pColor.withValues(alpha: 0.13),
                                borderRadius: BorderRadius.circular(AppTokens.pill),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    scenario.perspective.icon,
                                    size: 14,
                                    color: pColor,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    scenario.perspective.label,
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      color: pColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Spacer(),
                            if (linkedTerm != null)
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => TermDetailScreen(
                                        term: linkedTerm,
                                        controller: widget.controller,
                                      ),
                                    ),
                                  );
                                },
                                child: const Text('View term'),
                              ),
                          ],
                        ),
                        const SizedBox(height: AppTokens.s8),
                        Text(scenario.termTitle, style: theme.textTheme.titleMedium),
                        const SizedBox(height: AppTokens.s8),
                        Text(
                          'Situation',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(scenario.situation, style: theme.textTheme.bodyMedium),
                        const SizedBox(height: AppTokens.s8),
                        Text(
                          'Outcome',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: AppTokens.success,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(scenario.outcome, style: theme.textTheme.bodyMedium),
                        const SizedBox(height: AppTokens.s10),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(AppTokens.s10),
                          decoration: BoxDecoration(
                            color: pColor.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(AppTokens.r12),
                          ),
                          child: Text(
                            'Takeaway: ${scenario.takeaway}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurface,
                            ),
                          ),
                        ),
                      ],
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
