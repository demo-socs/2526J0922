import 'package:material_ui/material_ui.dart';

class AgreementClause {
  const AgreementClause({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.sampleWording,
    required this.plainMeaning,
    required this.whatToCheck,
    required this.redFlag,
    required this.icon,
    required this.colorValue,
    required this.relatedTermIds,
  });

  final String id;
  final String title;
  final String subtitle;
  final String sampleWording;
  final String plainMeaning;
  final List<String> whatToCheck;
  final String redFlag;
  final IconData icon;
  final int colorValue;
  final List<String> relatedTermIds;

  Color get color => Color(colorValue);
}

abstract final class WorkAgreementData {
  static const List<AgreementClause> clauses = [
    AgreementClause(
      id: 'role-and-duties',
      title: 'Role, Title & Duties Clause',
      subtitle: 'Defines your position, reporting line, and scope of work',
      sampleWording:
          '"The Employee is appointed as Product Support Associate reporting to the Customer Success Manager, performing the duties in Schedule A and other reasonable tasks related to the role."',
      plainMeaning:
          'This sets the boundaries of what you are hired to do. "Other reasonable tasks" should still fit your skill level and job description.',
      whatToCheck: [
        'Confirm the exact job title matches what was discussed during interviews.',
        'Ask for Schedule A (written job description) to be attached before signing.',
        'Check work location—office, hybrid days, or remote expectations.',
      ],
      redFlag:
          'Missing job description or overly broad wording like "any duties anywhere at any time."',
      icon: Icons.badge_outlined,
      colorValue: 0xFF0F6B78,
      relatedTermIds: ['scope-of-work', 'offer-letter', 'fixed-term-contract'],
    ),
    AgreementClause(
      id: 'compensation-and-pay',
      title: 'Compensation & Payment Clause',
      subtitle: 'Salary figure, pay cycle, overtime, and authorized deductions',
      sampleWording:
          '"The Employer shall pay a gross base salary of \$3,600 per month, payable on the last working day of each month, less statutory tax and authorized deductions."',
      plainMeaning:
          'Quotes your earnings before tax (gross pay) and sets when money hits your account. Take-home pay (net) will be lower after taxes and benefits.',
      whatToCheck: [
        'Verify currency, gross vs. net wording, and exact monthly/biweekly pay date.',
        'Check whether bonuses or commissions are discretionary or guaranteed on targets.',
        'Confirm overtime eligibility and how extra hours are approved and paid.',
      ],
      redFlag:
          'Broad clauses allowing employers to deduct unspecified "penalties" or losses without consent.',
      icon: Icons.payments_outlined,
      colorValue: 0xFF2D7D5F,
      relatedTermIds: ['gross-vs-net-pay', 'minimum-wage', 'payroll-deductions', 'overtime-pay'],
    ),
    AgreementClause(
      id: 'working-hours-and-leave',
      title: 'Working Hours & Leave Clause',
      subtitle: 'Standard schedule, rest breaks, and paid time off',
      sampleWording:
          '"Standard working hours are 40 hours per week, Monday to Friday, with a 30-minute meal break. The Employee accrues 18 days of paid annual leave per calendar year."',
      plainMeaning:
          'Establishes how many hours you are expected to work and how much paid rest and recovery time you earn each year.',
      whatToCheck: [
        'Confirm whether meal breaks are paid or unpaid and how shift changes are notified.',
        'Check if public holidays are separate from your annual leave balance.',
        'Read sick, parental, and compassionate leave notice rules carefully.',
      ],
      redFlag:
          'Unstated weekly hours or "reasonable additional hours" with zero overtime or TOIL policy.',
      icon: Icons.event_available_outlined,
      colorValue: 0xFF5B5FC7,
      relatedTermIds: ['working-hours', 'annual-leave', 'sick-leave', 'public-holidays'],
    ),
    AgreementClause(
      id: 'probation-clause',
      title: 'Probation & Confirmation Clause',
      subtitle: 'Initial trial period, review checkpoints, and confirmation',
      sampleWording:
          '"The first 3 months of employment constitute a probation period. Either party may terminate during probation with 1 week’s written notice."',
      plainMeaning:
          'Gives both sides time to check whether the job is a good fit. Core rights like agreed pay, safety, and fair treatment still apply from day one.',
      whatToCheck: [
        'Confirm exact probation length and whether it can be extended once.',
        'Ask when you will receive written performance feedback.',
        'Check whether benefits like paid leave or insurance begin during probation.',
      ],
      redFlag:
          'Indefinite probation periods with no written review criteria or confirmation date.',
      icon: Icons.hourglass_bottom_rounded,
      colorValue: 0xFFB4690E,
      relatedTermIds: ['probation-period', 'notice-period'],
    ),
    AgreementClause(
      id: 'confidentiality-and-ip',
      title: 'Confidentiality & IP Clause',
      subtitle: 'Protecting company information and ownership of work',
      sampleWording:
          '"The Employee shall not disclose confidential client or business information during or after employment. Work created using Company time or resources belongs to the Company."',
      plainMeaning:
          'Keeps trade secrets and client data private, and clarifies that work built on the job belongs to your employer—not personal projects on your own time.',
      whatToCheck: [
        'List any pre-existing personal projects or side work in writing if relevant.',
        'Confirm you may describe general skills (without private data) on your resume.',
        'Ask how long confidentiality rules apply after you leave.',
      ],
      redFlag:
          'Claims ownership over everything you invent even on weekends using personal devices.',
      icon: Icons.lock_outline_rounded,
      colorValue: 0xFFC05621,
      relatedTermIds: ['confidentiality-clause', 'intellectual-property', 'whistleblower-protection'],
    ),
    AgreementClause(
      id: 'termination-and-notice',
      title: 'Termination, Notice & Post-Exit Clause',
      subtitle: 'How employment ends, notice periods, and final settlement',
      sampleWording:
          '"After probation, either party may end this Agreement with 30 days’ written notice. All earned wages and accrued statutory leave will be paid in the final settlement."',
      plainMeaning:
          'Sets fair advance warning before either side ends the role, and protects your right to receive all earned pay and unused leave when leaving.',
      whatToCheck: [
        'Verify notice length is fair and clearly stated for both employer and employee.',
        'Check whether unused annual leave can be taken during notice or paid out.',
        'Read non-compete or non-solicitation duration, location, and scope carefully.',
      ],
      redFlag:
          'One-sided notice (you must give 2 months, employer gives 0) or sweeping 2-year industry bans.',
      icon: Icons.handshake_outlined,
      colorValue: 0xFF9B2C2C,
      relatedTermIds: ['notice-period', 'final-settlement', 'severance-pay', 'non-compete-clause'],
    ),
  ];
}
