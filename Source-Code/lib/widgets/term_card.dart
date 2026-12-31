import 'package:material_ui/material_ui.dart';

import '../models/glossary_term.dart';
import '../theme/app_tokens.dart';

class TermCard extends StatelessWidget {
  const TermCard({
    super.key,
    required this.term,
    required this.isSaved,
    required this.isUnderstood,
    required this.needsReview,
    required this.onTap,
    required this.onToggleSave,
    this.highlightQuery = '',
  });

  final GlossaryTerm term;
  final bool isSaved;
  final bool isUnderstood;
  final bool needsReview;
  final VoidCallback onTap;
  final VoidCallback onToggleSave;
  final String highlightQuery;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final categoryColor = term.category.color;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.s16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: categoryColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(AppTokens.r12),
                    ),
                    child: Icon(term.category.icon, size: 20, color: categoryColor),
                  ),
                  const SizedBox(width: AppTokens.s12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _HighlightedText(
                          text: term.term,
                          query: highlightQuery,
                          style: theme.textTheme.titleMedium,
                          highlightColor: scheme.primaryContainer,
                          highlightTextColor: scheme.onPrimaryContainer,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          term.category.label,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: categoryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: isSaved ? 'Remove bookmark' : 'Save term',
                    visualDensity: VisualDensity.compact,
                    onPressed: onToggleSave,
                    icon: Icon(
                      isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                      color: isSaved ? scheme.primary : scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.s10),
              _HighlightedText(
                text: term.shortDefinition,
                query: highlightQuery,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
                highlightColor: scheme.primaryContainer,
                highlightTextColor: scheme.onPrimaryContainer,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppTokens.s12),
              Row(
                children: [
                  Expanded(
                    child: Wrap(
                      spacing: AppTokens.s8,
                      runSpacing: 6,
                      children: [
                        _MiniBadge(
                          label: term.difficulty.label,
                          background: scheme.surfaceContainerHighest.withValues(alpha: 0.7),
                          foreground: scheme.onSurfaceVariant,
                        ),
                        if (isUnderstood)
                          _MiniBadge(
                            icon: Icons.check_circle_rounded,
                            label: 'Understood',
                            background: AppTokens.success.withValues(alpha: 0.14),
                            foreground: AppTokens.success,
                          ),
                        if (needsReview)
                          _MiniBadge(
                            icon: Icons.replay_rounded,
                            label: 'Needs review',
                            background: AppTokens.warning.withValues(alpha: 0.15),
                            foreground: AppTokens.warning,
                          ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: scheme.onSurfaceVariant.withValues(alpha: 0.65),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniBadge extends StatelessWidget {
  const _MiniBadge({
    this.icon,
    required this.label,
    required this.background,
    required this.foreground,
  });

  final IconData? icon;
  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppTokens.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: foreground),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: foreground,
                ),
          ),
        ],
      ),
    );
  }
}

class _HighlightedText extends StatelessWidget {
  const _HighlightedText({
    required this.text,
    required this.query,
    required this.style,
    required this.highlightColor,
    required this.highlightTextColor,
    this.maxLines,
    this.overflow = TextOverflow.clip,
  });

  final String text;
  final String query;
  final TextStyle? style;
  final Color highlightColor;
  final Color highlightTextColor;
  final int? maxLines;
  final TextOverflow overflow;

  @override
  Widget build(BuildContext context) {
    final tokens = query
        .trim()
        .toLowerCase()
        .split(RegExp(r'\s+'))
        .where((token) => token.length >= 2)
        .toSet()
        .toList();

    if (tokens.isEmpty) {
      return Text(
        text,
        style: style,
        maxLines: maxLines,
        overflow: overflow,
      );
    }

    final pattern = RegExp(
      tokens.map(RegExp.escape).join('|'),
      caseSensitive: false,
    );
    final spans = <TextSpan>[];
    var start = 0;

    for (final match in pattern.allMatches(text)) {
      if (match.start > start) {
        spans.add(TextSpan(text: text.substring(start, match.start)));
      }
      spans.add(
        TextSpan(
          text: text.substring(match.start, match.end),
          style: TextStyle(
            backgroundColor: highlightColor,
            color: highlightTextColor,
            fontWeight: FontWeight.w700,
          ),
        ),
      );
      start = match.end;
    }

    if (start < text.length) {
      spans.add(TextSpan(text: text.substring(start)));
    }

    return Text.rich(
      TextSpan(style: style, children: spans),
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
