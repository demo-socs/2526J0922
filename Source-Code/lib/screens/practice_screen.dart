import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/glossary_term.dart';
import '../providers/learning_controller.dart';
import '../services/glossary_data.dart';
import '../theme/app_theme.dart';
import '../theme/app_tokens.dart';
import 'term_detail_screen.dart';

enum _PracticeMode { quiz, flashcards }

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({super.key, required this.controller});

  final LearningController controller;

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  _PracticeMode _mode = _PracticeMode.quiz;
  TermCategory? _quizCategory;

  // Quiz state
  bool _quizActive = false;
  bool _quizFinished = false;
  List<PracticeQuestion> _questions = const [];
  int _questionIndex = 0;
  int? _selectedOption;
  int _correctCount = 0;
  final List<String> _missedTermIds = [];

  // Flashcard state
  TermFilterMode _flashcardFilter = TermFilterMode.all;
  int _cardIndex = 0;
  bool _showBack = false;

  Future<void> _copyQuizSummary(int correct, int total, int percent, List<GlossaryTerm> missed) async {
    final buffer = StringBuffer()
      ..writeln('WorkTerms Quiz Summary')
      ..writeln('Score: $correct/$total ($percent%)');
    if (missed.isNotEmpty) {
      buffer.writeln('Terms to revisit: ${missed.map((t) => t.term).join(', ')}');
    } else {
      buffer.writeln('Terms to revisit: None');
    }
    await Clipboard.setData(ClipboardData(text: buffer.toString()));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Quiz summary copied to clipboard')),
    );
  }

  void _startQuiz({bool reviewOnly = false}) {
    List<PracticeQuestion> pool;
    if (reviewOnly && widget.controller.reviewTermIds.isNotEmpty) {
      pool = GlossaryData.questionsForTermIds(widget.controller.reviewTermIds);
    } else {
      pool = GlossaryData.questionsForCategory(_quizCategory);
    }
    if (pool.isEmpty) {
      pool = GlossaryData.questions;
    }

    setState(() {
      _questions = pool;
      _questionIndex = 0;
      _selectedOption = null;
      _correctCount = 0;
      _missedTermIds.clear();
      _quizActive = true;
      _quizFinished = false;
    });
  }

  void _selectAnswer(int index) {
    if (_selectedOption != null) return;
    final question = _questions[_questionIndex];
    final isCorrect = index == question.correctIndex;
    setState(() {
      _selectedOption = index;
      if (isCorrect) {
        _correctCount += 1;
      } else if (!_missedTermIds.contains(question.termId)) {
        _missedTermIds.add(question.termId);
      }
    });
  }

  void _nextQuestion() {
    if (_questionIndex + 1 >= _questions.length) {
      widget.controller.recordQuizResult(
        correct: _correctCount,
        total: _questions.length,
      );
      setState(() {
        _quizFinished = true;
      });
    } else {
      setState(() {
        _questionIndex += 1;
        _selectedOption = null;
      });
    }
  }

  void _exitQuiz() {
    setState(() {
      _quizActive = false;
      _quizFinished = false;
      _selectedOption = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hPad = AppTokens.horizontalPadding(context);
    return Scaffold(
      appBar: AppBar(
        titleSpacing: hPad,
        title: const Text('Practice'),
        actions: [
          if (_quizActive && !_quizFinished)
            TextButton(onPressed: _exitQuiz, child: const Text('Exit')),
        ],
      ),
      body: ResponsiveContent(
        child: Column(
          children: [
            if (!_quizActive)
              Padding(
                padding: EdgeInsets.fromLTRB(hPad, AppTokens.s4, hPad, AppTokens.s12),
                child: SegmentedButton<_PracticeMode>(
                  segments: const [
                    ButtonSegment(
                      value: _PracticeMode.quiz,
                      icon: Icon(Icons.quiz_rounded, size: 18),
                      label: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text('Scenario Quiz'),
                      ),
                    ),
                    ButtonSegment(
                      value: _PracticeMode.flashcards,
                      icon: Icon(Icons.style_rounded, size: 18),
                      label: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text('Flashcards'),
                      ),
                    ),
                  ],
                  selected: {_mode},
                  onSelectionChanged: (set) {
                    setState(() {
                      _mode = set.first;
                    });
                  },
                ),
              ),
            Expanded(
              child: _quizActive
                  ? (_quizFinished ? _buildQuizResult(theme) : _buildQuizQuestion(theme))
                  : (_mode == _PracticeMode.quiz
                      ? _buildQuizLobby(theme)
                      : _buildFlashcards(theme)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizLobby(ThemeData theme) {
    final scheme = theme.colorScheme;
    final availableCount = GlossaryData.questionsForCategory(_quizCategory).length;
    final reviewQuestions =
        GlossaryData.questionsForTermIds(widget.controller.reviewTermIds);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Check Your Understanding',
                  style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                Text(
                  'Practice with realistic workplace scenarios and get plain-language explanations after every question.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _ScoreTile(
                        label: 'Attempts',
                        value: '${widget.controller.quizAttempts}',
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _ScoreTile(
                        label: 'Last Score',
                        value: widget.controller.quizAttempts > 0
                            ? '${widget.controller.lastQuizPercent}%'
                            : '--',
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _ScoreTile(
                        label: 'Best Score',
                        value: widget.controller.bestQuizPercent > 0
                            ? '${widget.controller.bestQuizPercent}%'
                            : '--',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Choose a Topic',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ChoiceChip(
              label: Text('All Topics (${GlossaryData.questions.length})'),
              selected: _quizCategory == null,
              onSelected: (_) => setState(() => _quizCategory = null),
            ),
            ...TermCategory.values.map((category) {
              final count = GlossaryData.questionsForCategory(category).length;
              return ChoiceChip(
                label: Text('${category.shortLabel} ($count)'),
                selected: _quizCategory == category,
                onSelected: (_) => setState(() => _quizCategory = category),
              );
            }),
          ],
        ),
        const SizedBox(height: 22),
        FilledButton.icon(
          onPressed: () => _startQuiz(),
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          icon: const Icon(Icons.play_arrow_rounded),
          label: Text('Start Quiz ($availableCount questions)'),
        ),
        if (reviewQuestions.isNotEmpty) ...[
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () => _startQuiz(reviewOnly: true),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            icon: const Icon(Icons.replay_outlined),
            label: Text('Practice Needs-Review Terms (${reviewQuestions.length})'),
          ),
        ],
      ],
    );
  }

  Widget _buildQuizQuestion(ThemeData theme) {
    final scheme = theme.colorScheme;
    final question = _questions[_questionIndex];
    final answered = _selectedOption != null;
    final isCorrect = _selectedOption == question.correctIndex;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        Row(
          children: [
            Text(
              'Question ${_questionIndex + 1} of ${_questions.length}',
              style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const Spacer(),
            Text(
              '$_correctCount correct',
              style: theme.textTheme.labelMedium?.copyWith(
                color: AppTheme.success,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: (_questionIndex + 1) / _questions.length,
            minHeight: 7,
          ),
        ),
        const SizedBox(height: 18),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: question.category.color.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    question.category.label,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: question.category.color,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  question.scenarioContext,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                    fontStyle: FontStyle.italic,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  question.prompt,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        ...List.generate(question.options.length, (index) {
          final isSelected = _selectedOption == index;
          final isRightOption = index == question.correctIndex;
          Color? borderColor;
          Color? fillColor;
          IconData? trailingIcon;

          if (answered) {
            if (isRightOption) {
              borderColor = AppTheme.success;
              fillColor = AppTheme.success.withValues(alpha: 0.1);
              trailingIcon = Icons.check_circle;
            } else if (isSelected && !isRightOption) {
              borderColor = scheme.error;
              fillColor = scheme.error.withValues(alpha: 0.08);
              trailingIcon = Icons.cancel;
            }
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              color: fillColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: borderColor ?? scheme.outlineVariant.withValues(alpha: 0.65),
                  width: (isRightOption && answered) || isSelected ? 1.8 : 1,
                ),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: answered ? null : () => _selectAnswer(index),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          question.options[index],
                          style: theme.textTheme.bodyMedium?.copyWith(height: 1.35),
                        ),
                      ),
                      if (trailingIcon != null) ...[
                        const SizedBox(width: 8),
                        Icon(
                          trailingIcon,
                          color: isRightOption ? AppTheme.success : scheme.error,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
        if (answered) ...[
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: (isCorrect ? AppTheme.success : AppTheme.warning)
                  .withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isCorrect ? 'Correct!' : 'Good learning moment',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: isCorrect ? AppTheme.success : AppTheme.warning,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  question.explanation,
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _nextQuestion,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: Text(
              _questionIndex + 1 >= _questions.length ? 'See Results' : 'Next Question',
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildQuizResult(ThemeData theme) {
    final total = _questions.length;
    final percent = total == 0 ? 0 : ((_correctCount / total) * 100).round();
    final missedTerms = _missedTermIds
        .map(GlossaryData.findById)
        .whereType<GlossaryTerm>()
        .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Icon(
                  percent >= 75 ? Icons.emoji_events_outlined : Icons.auto_stories_outlined,
                  size: 52,
                  color: percent >= 75 ? AppTheme.success : theme.colorScheme.primary,
                ),
                const SizedBox(height: 12),
                Text(
                  '$percent%',
                  style: theme.textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Text(
                  'You answered $_correctCount out of $total correctly',
                  style: theme.textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  percent >= 80
                      ? 'Great grasp of workplace agreement terms!'
                      : 'Review the missed terms below and try again whenever you are ready.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (missedTerms.isNotEmpty) ...[
          const SizedBox(height: 20),
          Text(
            'Terms to Revisit',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          ...missedTerms.map(
            (term) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  leading: Icon(term.category.icon, color: term.category.color),
                  title: Text(term.term, style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text(term.shortDefinition, maxLines: 2, overflow: TextOverflow.ellipsis),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => TermDetailScreen(
                          term: term,
                          controller: widget.controller,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
        const SizedBox(height: 18),
        FilledButton.icon(
          onPressed: () => _startQuiz(),
          style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
          icon: const Icon(Icons.refresh),
          label: const Text('Try Again'),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: () => _copyQuizSummary(_correctCount, total, percent, missedTerms),
          style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
          icon: const Icon(Icons.copy_outlined),
          label: const Text('Copy Summary'),
        ),
        const SizedBox(height: 10),
        OutlinedButton(
          onPressed: _exitQuiz,
          style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
          child: const Text('Back to Practice Home'),
        ),
      ],
    );
  }

  Widget _buildFlashcards(ThemeData theme) {
    final controller = widget.controller;
    final terms = switch (_flashcardFilter) {
      TermFilterMode.saved => controller.termsForSavedView(TermFilterMode.saved),
      TermFilterMode.needsReview =>
        controller.termsForSavedView(TermFilterMode.needsReview),
      _ => GlossaryData.terms,
    };

    if (terms.isEmpty) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        child: Column(
          children: [
            _buildFlashcardFilterBar(),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.style_outlined,
                      size: 48,
                      color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _flashcardFilter == TermFilterMode.saved
                          ? 'No saved flashcards yet'
                          : 'No terms marked for review',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () => setState(() {
                        _flashcardFilter = TermFilterMode.all;
                        _cardIndex = 0;
                        _showBack = false;
                      }),
                      child: const Text('Show all terms'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

    final safeIndex = _cardIndex % terms.length;
    final term = terms[safeIndex];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      child: Column(
        children: [
          _buildFlashcardFilterBar(),
          const SizedBox(height: 8),
          Text(
            'Card ${safeIndex + 1} of ${terms.length}  •  Tap card to flip',
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => setState(() => _showBack = !_showBack),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: SingleChildScrollView(
                      child: _showBack
                          ? Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  term.term,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: term.category.color,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  term.shortDefinition,
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    height: 1.35,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Example: ${term.exampleScenario}',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                    height: 1.5,
                                  ),
                                ),
                              ],
                            )
                          : Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: term.category.color.withValues(alpha: 0.14),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    term.category.icon,
                                    size: 32,
                                    color: term.category.color,
                                  ),
                                ),
                                const SizedBox(height: 18),
                                Text(
                                  term.term,
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.headlineSmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  term.category.label,
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    color: term.category.color,
                                  ),
                                ),
                                const SizedBox(height: 24),
                                Text(
                                  'Tap to reveal definition & example',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    controller.markNeedsReview(term.id);
                    setState(() {
                      _cardIndex = (_cardIndex + 1) % terms.length;
                      _showBack = false;
                    });
                  },
                  icon: const Icon(Icons.replay_outlined),
                  label: const Text('Review Again'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () {
                    controller.markUnderstood(term.id);
                    setState(() {
                      _cardIndex = (_cardIndex + 1) % terms.length;
                      _showBack = false;
                    });
                  },
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Got It'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFlashcardFilterBar() {
    final modes = [
      (TermFilterMode.all, 'All (${GlossaryData.terms.length})'),
      (TermFilterMode.saved, 'Saved (${widget.controller.savedCount})'),
      (TermFilterMode.needsReview, 'Review (${widget.controller.reviewCount})'),
    ];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: modes.map((entry) {
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(entry.$2),
              selected: _flashcardFilter == entry.$1,
              onSelected: (_) => setState(() {
                _flashcardFilter = entry.$1;
                _cardIndex = 0;
                _showBack = false;
              }),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _ScoreTile extends StatelessWidget {
  const _ScoreTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }
}
