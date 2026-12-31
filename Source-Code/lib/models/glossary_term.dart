import 'package:material_ui/material_ui.dart';

enum TermCategory {
  contractsAndRole(
    label: 'Contracts',
    shortLabel: 'Contracts',
    description: 'Offer letters, fixed-term agreements, job scope, and probation clauses.',
    overview:
        'Work contracts define the foundation of your role—start date, duties, probation period, and whether you are classified as an employee or independent contractor.',
    keyPoints: [
      'Always read the written agreement alongside your offer letter before signing.',
      'Check probation duration, review milestones, and renewal terms.',
      'Verify whether your role classification matches your actual day-to-day control.',
    ],
    icon: Icons.description_outlined,
    colorValue: 0xFF0F6B78,
  ),
  payAndHours(
    label: 'Salary & Pay',
    shortLabel: 'Salary',
    description: 'Gross vs. net pay, minimum wage, overtime, deductions, and bonuses.',
    overview:
        'Salary and working-hour terms explain how you are compensated, what deductions are lawful, and how extra hours, bonuses, and commissions are calculated and paid.',
    keyPoints: [
      'Budget living costs using net (take-home) pay rather than gross salary.',
      'Review every itemized payslip and ask about unfamiliar deductions in writing.',
      'Confirm overtime eligibility and approval rules before working extra hours.',
    ],
    icon: Icons.payments_outlined,
    colorValue: 0xFF2D7D5F,
  ),
  leaveAndTimeOff(
    label: 'Leave & Time Off',
    shortLabel: 'Leave',
    description: 'Annual, sick, parental, compassionate, unpaid leave, and public holidays.',
    overview:
        'Leave clauses protect your rest, health, and family responsibilities. They specify how days accrue, how to notify your manager, and what happens to unused balances.',
    keyPoints: [
      'Know how paid leave accrues each month and whether unused days roll over.',
      'Follow agreed notice steps for sick, parental, and compassionate leave.',
      'Get written confirmation of approved dates and return terms for unpaid leave.',
    ],
    icon: Icons.event_available_outlined,
    colorValue: 0xFF5B5FC7,
  ),
  rightsAndSafety(
    label: 'Rights & Safety',
    shortLabel: 'Rights',
    description: 'Safe workplaces, equal treatment, grievances, NDA, IP, and whistleblowing.',
    overview:
        'Workplace rights safeguard your dignity, safety, and fair treatment—while confidentiality, IP, and ethics policies clarify responsibilities you share with your employer.',
    keyPoints: [
      'Report unsafe conditions, harassment, or serious wrongdoing through documented channels.',
      'Keep objective records of dates, messages, and written outcomes when raising concerns.',
      'Separate personal side projects from company time, devices, and confidential data.',
    ],
    icon: Icons.verified_user_outlined,
    colorValue: 0xFFC05621,
  ),
  endingEmployment(
    label: 'Employment & Exit',
    shortLabel: 'Employment',
    description: 'Notice periods, severance, final settlement, and post-employment clauses.',
    overview:
        'Ending-employment terms govern how either side concludes the work relationship fairly—covering notice timing, severance, final payouts, and post-exit restrictions.',
    keyPoints: [
      'Submit notice in writing to establish a clear start and end date.',
      'Save personal copies of payslips, contracts, and reviews before leaving.',
      'Review separation agreements, non-compete, and non-solicitation rules carefully.',
    ],
    icon: Icons.handshake_outlined,
    colorValue: 0xFF9B2C2C,
  );

  const TermCategory({
    required this.label,
    required this.shortLabel,
    required this.description,
    required this.overview,
    required this.keyPoints,
    required this.icon,
    required this.colorValue,
  });

  final String label;
  final String shortLabel;
  final String description;
  final String overview;
  final List<String> keyPoints;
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
