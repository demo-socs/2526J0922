import 'package:material_ui/material_ui.dart';

enum TermCategory {
  contractsAndRole(
    label: 'Contracts & Role',
    shortLabel: 'Contracts',
    description: 'Core agreement types, job scope, and probation terms.',
    icon: Icons.description_outlined,
    colorValue: 0xFF0F6B78,
  ),
  payAndHours(
    label: 'Pay & Hours',
    shortLabel: 'Pay & Hours',
    description: 'Compensation structure, overtime, deductions, and schedules.',
    icon: Icons.payments_outlined,
    colorValue: 0xFF2D7D5F,
  ),
  leaveAndTimeOff(
    label: 'Leave & Time Off',
    shortLabel: 'Leave',
    description: 'Annual leave, sick days, public holidays, and parental leave.',
    icon: Icons.event_available_outlined,
    colorValue: 0xFF5B5FC7,
  ),
  rightsAndSafety(
    label: 'Rights & Safety',
    shortLabel: 'Rights',
    description: 'Workplace safety, privacy, equal treatment, and grievance paths.',
    icon: Icons.verified_user_outlined,
    colorValue: 0xFFC05621,
  ),
  endingEmployment(
    label: 'Ending Employment',
    shortLabel: 'Ending',
    description: 'Notice periods, termination, severance, and final settlements.',
    icon: Icons.handshake_outlined,
    colorValue: 0xFF9B2C2C,
  );

  const TermCategory({
    required this.label,
    required this.shortLabel,
    required this.description,
    required this.icon,
    required this.colorValue,
  });

  final String label;
  final String shortLabel;
  final String description;
  final IconData icon;
  final int colorValue;

  Color get color => Color(colorValue);
}

enum TermDifficulty {
  essential('Essential'),
  intermediate('Intermediate'),
  advanced('Important Detail');

  const TermDifficulty(this.label);
  final String label;
}

enum TermFilterMode {
  all('All'),
  saved('Saved'),
  understood('Understood'),
  needsReview('Needs Review');

  const TermFilterMode(this.label);
  final String label;
}

class GlossaryTerm {
  const GlossaryTerm({
    required this.id,
    required this.term,
    required this.shortDefinition,
    required this.detailedExplanation,
    required this.category,
    required this.difficulty,
    required this.exampleScenario,
    required this.employeeRights,
    required this.employeeResponsibilities,
    required this.practicalGuidance,
    required this.relatedTermIds,
    this.tags = const [],
  });

  final String id;
  final String term;
  final String shortDefinition;
  final String detailedExplanation;
  final TermCategory category;
  final TermDifficulty difficulty;
  final String exampleScenario;
  final List<String> employeeRights;
  final List<String> employeeResponsibilities;
  final List<String> practicalGuidance;
  final List<String> relatedTermIds;
  final List<String> tags;

  bool matchesQuery(String rawQuery) => searchScore(rawQuery) > 0;

  /// Scores how strongly this term matches a single- or multi-word keyword query.
  /// Higher scores appear first in search results; 0 means no match.
  int searchScore(String rawQuery) {
    final normalized = rawQuery.trim().toLowerCase();
    if (normalized.isEmpty) return 1;

    final tokens = normalized
        .split(RegExp(r'\s+'))
        .where((token) => token.isNotEmpty)
        .toList();
    if (tokens.isEmpty) return 1;

    final lowerTerm = term.toLowerCase();
    final lowerShort = shortDefinition.toLowerCase();
    final lowerDetailed = detailedExplanation.toLowerCase();
    final lowerCategory = category.label.toLowerCase();
    final lowerExample = exampleScenario.toLowerCase();
    final lowerTags = tags.map((tag) => tag.toLowerCase()).toList();
    final lowerRights = employeeRights.join(' ').toLowerCase();
    final lowerResponsibilities = employeeResponsibilities.join(' ').toLowerCase();
    final lowerGuidance = practicalGuidance.join(' ').toLowerCase();

    var total = 0;
    if (lowerTerm == normalized) {
      total += 120;
    } else if (lowerTerm.startsWith(normalized)) {
      total += 70;
    } else if (lowerTerm.contains(normalized)) {
      total += 45;
    }

    for (final token in tokens) {
      var tokenScore = 0;
      if (lowerTerm.contains(token)) tokenScore += 30;
      if (lowerTags.any((tag) => tag.contains(token))) tokenScore += 20;
      if (lowerCategory.contains(token)) tokenScore += 15;
      if (lowerShort.contains(token)) tokenScore += 12;
      if (lowerDetailed.contains(token)) tokenScore += 6;
      if (lowerExample.contains(token)) tokenScore += 4;
      if (lowerRights.contains(token) ||
          lowerResponsibilities.contains(token) ||
          lowerGuidance.contains(token)) {
        tokenScore += 3;
      }

      if (tokenScore == 0) return 0;
      total += tokenScore;
    }

    return total;
  }
}

class PracticeQuestion {
  const PracticeQuestion({
    required this.id,
    required this.termId,
    required this.category,
    required this.scenarioContext,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final String termId;
  final TermCategory category;
  final String scenarioContext;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class ChecklistItem {
  const ChecklistItem({
    required this.id,
    required this.title,
    required this.detail,
  });

  final String id;
  final String title;
  final String detail;
}

class StudyGuide {
  const StudyGuide({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.summary,
    required this.items,
    required this.tip,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final String summary;
  final List<ChecklistItem> items;
  final String tip;
}
