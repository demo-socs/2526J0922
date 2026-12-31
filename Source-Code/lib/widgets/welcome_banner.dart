import 'package:material_ui/material_ui.dart';

import '../theme/app_tokens.dart';

class WelcomeBanner extends StatelessWidget {
  const WelcomeBanner({
    super.key,
    required this.understoodCount,
    required this.totalTerms,
    required this.onPrimaryAction,
  });

  final int understoodCount;
  final int totalTerms;
  final VoidCallback onPrimaryAction;

  String _greetingForNow() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final hasStarted = understoodCount > 0;
    final isComplete = totalTerms > 0 && understoodCount >= totalTerms;

    final subtitle = isComplete
        ? 'You have marked all $totalTerms terms understood. Revisit guides or test yourself anytime.'
        : hasStarted
            ? 'Great momentum—keep exploring key rights, pay rules, and practical guidance.'
            : 'New to work agreements? Start with plain-language definitions, rights, and examples.';

    final ctaLabel = isComplete
        ? 'Review Glossary'
        : hasStarted
            ? 'Continue Learning'
            : 'Start Learning';

    return Container(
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
          Wrap(
            spacing: AppTokens.s8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: scheme.surface,
                  borderRadius: BorderRadius.circular(AppTokens.pill),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.waving_hand_rounded,
                      size: 14,
                      color: AppTokens.accent,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _greetingForNow(),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                'Plain-Language Guide',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: scheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.s12),
          Text(
            'Welcome to WorkTerms',
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppTokens.s16),
          FilledButton.icon(
            onPressed: onPrimaryAction,
            icon: Icon(
              isComplete ? Icons.auto_stories_rounded : Icons.arrow_forward_rounded,
              size: 18,
            ),
            label: Text(ctaLabel),
          ),
        ],
      ),
    );
  }
}
