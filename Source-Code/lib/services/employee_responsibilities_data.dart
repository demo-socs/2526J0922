import 'package:material_ui/material_ui.dart';

class ResponsibilityExample {
  const ResponsibilityExample({
    required this.situation,
    required this.goodApproach,
    required this.takeaway,
  });

  final String situation;
  final String goodApproach;
  final String takeaway;
}

class EmployeeResponsibilityTopic {
  const EmployeeResponsibilityTopic({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.summary,
    required this.icon,
    required this.colorValue,
    required this.expectations,
    required this.examples,
    required this.helpfulHabits,
    required this.relatedTermIds,
  });

  final String id;
  final String title;
  final String subtitle;
  final String summary;
  final IconData icon;
  final int colorValue;
  final List<String> expectations;
  final List<ResponsibilityExample> examples;
  final List<String> helpfulHabits;
  final List<String> relatedTermIds;

  Color get color => Color(colorValue);
}

abstract final class EmployeeResponsibilitiesData {
  static const List<EmployeeResponsibilityTopic> topics = [
    EmployeeResponsibilityTopic(
      id: 'workplace-duties',
      title: 'Workplace Duties',
      subtitle: 'Delivering your role reliably and communicating early',
      summary:
          'Performing your agreed scope of work with care, honesty, and teamwork helps everyone meet deadlines and protects your professional reputation.',
      icon: Icons.work_outline_rounded,
      colorValue: 0xFF0F6B78,
      expectations: [
        'Complete assigned tasks within agreed quality standards and deadlines.',
        'Flag workload blockers or tasks outside your role scope early and politely.',
        'Use company tools, equipment, and confidential data responsibly.',
        'Prepare clear handovers before taking leave or ending employment.',
      ],
      examples: [
        ResponsibilityExample(
          situation:
              'Rohan realizes on Wednesday that a Friday client report will be delayed because data from another team is missing.',
          goodApproach:
              'He emails his manager Wednesday afternoon explaining the blocker, shares what is already done, and proposes an updated timeline.',
          takeaway:
              'Early, honest communication lets the team adjust—waiting until Friday creates avoidable stress.',
        ),
        ResponsibilityExample(
          situation:
              'Meera is asked to regularly approve invoices even though she was hired as a junior coordinator without finance training.',
          goodApproach:
              'She refers to her scope of work, asks for written guidance or training, and confirms who holds final approval authority.',
          takeaway:
              'Clarifying duties protects both you and the company from costly mistakes.',
        ),
      ],
      helpfulHabits: [
        'Keep a short weekly checklist of priorities and deadlines.',
        'Confirm verbal instructions in a brief follow-up message.',
        'Store work files only on approved company devices and folders.',
      ],
      relatedTermIds: ['scope-of-work', 'confidentiality-clause', 'intellectual-property'],
    ),
    EmployeeResponsibilityTopic(
      id: 'discipline-and-conduct',
      title: 'Discipline & Conduct',
      subtitle: 'Respectful behavior, policies, and safety standards',
      summary:
          'Workplace discipline means following reasonable rules, treating colleagues with respect, acting honestly, and responding constructively to feedback.',
      icon: Icons.balance_rounded,
      colorValue: 0xFF5B5FC7,
      expectations: [
        'Follow safety rules, security protocols, and handbook policies consistently.',
        'Treat coworkers, clients, and managers professionally—online and in person.',
        'Protect sensitive customer, payroll, and business information from misuse.',
        'Respond calmly and factually if raised in a review or grievance meeting.',
      ],
      examples: [
        ResponsibilityExample(
          situation:
              'During a busy shift in a warehouse, a coworker skips wearing safety gloves to finish faster.',
          goodApproach:
              'Aisha politely reminds her colleague of the safety rule and reports the missing spare gloves to the supervisor so the whole team stays safe.',
          takeaway:
              'Following safety procedures is a shared duty that prevents serious injuries.',
        ),
        ResponsibilityExample(
          situation:
              'Two teammates disagree strongly on a project deadline inside a group chat.',
          goodApproach:
              'Instead of sending sarcastic messages publicly, Daniel suggests a 10-minute call to agree on priorities and records the decision professionally.',
          takeaway:
              'Professional conduct keeps disagreements focused on solutions rather than personal conflict.',
        ),
      ],
      helpfulHabits: [
        'Pause and reread heated messages before hitting send.',
        'Ask for clarification politely if a policy seems unclear.',
        'Complete required compliance and safety refreshers on time.',
      ],
      relatedTermIds: ['equal-treatment', 'health-and-safety', 'grievance-procedure'],
    ),
    EmployeeResponsibilityTopic(
      id: 'attendance-and-punctuality',
      title: 'Attendance & Punctuality',
      subtitle: 'Reliable schedules, accurate timekeeping, and notice',
      summary:
          'Consistent attendance and accurate timesheets help teams coordinate fairly. When unexpected delays or illness occur, prompt notice is essential.',
      icon: Icons.access_time_rounded,
      colorValue: 0xFF2D7D5F,
      expectations: [
        'Arrive or log in ready to work at your agreed shift start time.',
        'Record start, finish, break, and overtime hours truthfully.',
        'Notify your manager promptly through the agreed channel if late or unwell.',
        'Request planned annual leave in advance and arrange basic task coverage.',
      ],
      examples: [
        ResponsibilityExample(
          situation:
              'Vikram wakes up with a high fever 90 minutes before his morning retail shift.',
          goodApproach:
              'He immediately messages his store manager via the official shift app so they can arrange cover before opening, then submits a note later if required.',
          takeaway:
              'Timely notice respects your team while keeping your health details private.',
        ),
        ResponsibilityExample(
          situation:
              'A heavy rain delay means Priya will arrive 25 minutes late to a scheduled 9:00 AM stand-up.',
          goodApproach:
              'At 8:20 AM she sends a quick update with her realistic ETA and checks whether someone else can share her status note during the meeting.',
          takeaway:
              'Communicating early prevents teammates from waiting and shows dependability.',
        ),
      ],
      helpfulHabits: [
        'Double-check shift rosters and holiday calendars at the start of each week.',
        'Log overtime and breaks the same day so records stay accurate.',
        'Keep proof of leave approvals and doctor’s notes when policy requires them.',
      ],
      relatedTermIds: ['working-hours', 'sick-leave', 'annual-leave', 'overtime-pay'],
    ),
  ];
}
