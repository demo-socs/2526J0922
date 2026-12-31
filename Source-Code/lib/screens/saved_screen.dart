import 'package:material_ui/material_ui.dart';

import '../models/glossary_term.dart';
import '../providers/learning_controller.dart';
import '../services/glossary_data.dart';
import '../theme/app_tokens.dart';
import '../widgets/term_card.dart';
import 'term_detail_screen.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({
    super.key,
    required this.controller,
    required this.onBrowseGlossary,
    required this.onStartPractice,
  });

  final LearningController controller;
  final VoidCallback onBrowseGlossary;
  final VoidCallback onStartPractice;

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  TermFilterMode _tab = TermFilterMode.saved;

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final items = controller.termsForSavedView(_tab);
    final hasMatchingQuestions = GlossaryData.questionsForTermIds(
      items.map((t) => t.id).toSet(),
    ).isNotEmpty;

    final hPad = AppTokens.horizontalPadding(context);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: hPad,
        title: const Text('Saved & Progress'),
      ),
      body: ResponsiveContent(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(hPad, AppTokens.s4, hPad, AppTokens.s12),
              child: SegmentedButton<TermFilterMode>(
                segments: [
                  ButtonSegment(
                    value: TermFilterMode.saved,
                    label: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text('Saved (${controller.savedCount})'),
                    ),
                  ),
                  ButtonSegment(
                    value: TermFilterMode.needsReview,
                    label: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text('Review (${controller.reviewCount})'),
                    ),
                  ),
                  ButtonSegment(
                    value: TermFilterMode.understood,
                    label: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text('Done (${controller.understoodCount})'),
                    ),
                  ),
                ],
                selected: {_tab},
                onSelectionChanged: (set) => setState(() => _tab = set.first),
              ),
            ),
          if (items.isNotEmpty && hasMatchingQuestions)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: widget.onStartPractice,
                  icon: const Icon(Icons.quiz_outlined, size: 18),
                  label: const Text('Practice items'),
                ),
              ),
            ),
          Expanded(
            child: items.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            switch (_tab) {
                              TermFilterMode.saved => Icons.bookmark_border,
                              TermFilterMode.needsReview => Icons.replay_outlined,
                              _ => Icons.check_circle_outline,
                            },
                            size: 52,
                            color: scheme.onSurfaceVariant.withValues(alpha: 0.55),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            switch (_tab) {
                              TermFilterMode.saved => 'No saved terms yet',
                              TermFilterMode.needsReview => 'Nothing marked for review',
                              _ => 'No understood terms yet',
                            },
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            switch (_tab) {
                              TermFilterMode.saved =>
                                'Bookmark important terms while browsing so you can revisit them anytime.',
                              TermFilterMode.needsReview =>
                                'Mark tricky terms as Needs Review from any term page or flashcard.',
                              _ =>
                                'Study terms in the glossary or practice flashcards to track your mastery.',
                            },
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 18),
                          FilledButton.tonalIcon(
                            onPressed: _tab == TermFilterMode.needsReview
                                ? widget.onStartPractice
                                : widget.onBrowseGlossary,
                            icon: Icon(
                              _tab == TermFilterMode.needsReview
                                  ? Icons.quiz_outlined
                                  : Icons.menu_book_outlined,
                            ),
                            label: Text(
                              _tab == TermFilterMode.needsReview
                                  ? 'Go to Practice'
                                  : 'Browse Glossary',
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final term = items[index];
                      return TermCard(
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
                      );
                    },
                  ),
          ),
        ],
        ),
      ),
    );
  }
}
