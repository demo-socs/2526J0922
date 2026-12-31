import 'package:material_ui/material_ui.dart';

enum ScenarioPerspective {
  employee('Employee', Icons.person_outline_rounded, 0xFF0F6B78),
  employer('Employer', Icons.business_outlined, 0xFF5B5FC7);

  const ScenarioPerspective(this.label, this.icon, this.colorValue);
  final String label;
  final IconData icon;
  final int colorValue;

  Color get color => Color(colorValue);
}

class WorkplaceScenario {
  const WorkplaceScenario({
    required this.id,
    required this.termId,
    required this.termTitle,
    required this.perspective,
    required this.situation,
    required this.outcome,
    required this.takeaway,
  });

  final String id;
  final String termId;
  final String termTitle;
  final ScenarioPerspective perspective;
  final String situation;
  final String outcome;
  final String takeaway;
}

abstract final class PracticalScenariosData {
  static const List<WorkplaceScenario> scenarios = [
    WorkplaceScenario(
      id: 'sc-probation-emp',
      termId: 'probation-period',
      termTitle: 'Probation Period',
      perspective: ScenarioPerspective.employee,
      situation:
          'Neha is 6 weeks into a 3-month probation and has not received any feedback on her goals yet.',
      outcome:
          'She asks her manager for a short check-in meeting and gets written expectations before her final review.',
      takeaway:
          'Employees can politely request clear criteria early rather than waiting until probation ends.',
    ),
    WorkplaceScenario(
      id: 'sc-probation-empr',
      termId: 'probation-period',
      termTitle: 'Probation Period',
      perspective: ScenarioPerspective.employer,
      situation:
          'A team lead notices a new hire is struggling with a core software tool during month two of probation.',
      outcome:
          'The employer documents the gap, schedules two training sessions, and sets a clear 4-week milestone review.',
      takeaway:
          'Fair, written probation check-ins give new hires a genuine chance to succeed and reduce disputes.',
    ),
    WorkplaceScenario(
      id: 'sc-overtime-emp',
      termId: 'overtime-pay',
      termTitle: 'Overtime Pay',
      perspective: ScenarioPerspective.employee,
      situation:
          'A manager asks Kabir to stay 3 extra hours twice this week to finish a client rollout.',
      outcome:
          'Kabir sends a quick message confirming the extra hours are approved for 1.5x overtime and logs them accurately.',
      takeaway:
          'Brief written confirmation protects employees from unpaid extra hours.',
    ),
    WorkplaceScenario(
      id: 'sc-overtime-empr',
      termId: 'overtime-pay',
      termTitle: 'Overtime Pay',
      perspective: ScenarioPerspective.employer,
      situation:
          'A growing café notices staff staying 45 minutes late after closing without pre-approval, creating surprise payroll costs.',
      outcome:
          'The owner clarifies closing duties, sets a written overtime approval rule, and pays all already-worked hours fairly.',
      takeaway:
          'Employers must pay worked overtime while putting clear approval processes in place going forward.',
    ),
    WorkplaceScenario(
      id: 'sc-leave-emp',
      termId: 'annual-leave',
      termTitle: 'Annual Leave',
      perspective: ScenarioPerspective.employee,
      situation:
          'Tara wants 5 days of annual leave during a busy quarter and checks her policy 6 weeks ahead.',
      outcome:
          'She submits her request early with a simple handover note so her tasks are covered and gets approval in writing.',
      takeaway:
          'Advance notice and simple handovers make leave approvals smooth for everyone.',
    ),
    WorkplaceScenario(
      id: 'sc-leave-empr',
      termId: 'sick-leave',
      termTitle: 'Sick Leave',
      perspective: ScenarioPerspective.employer,
      situation:
          'An employee calls in sick for one day due to a migraine and shares no medical details.',
      outcome:
          'The manager acknowledges the absence respectfully without asking for private diagnoses, since policy only requires a note after 3 consecutive days.',
      takeaway:
          'Respecting privacy during short sick leave builds trust and follows good workplace standards.',
    ),
    WorkplaceScenario(
      id: 'sc-notice-emp',
      termId: 'notice-period',
      termTitle: 'Notice Period',
      perspective: ScenarioPerspective.employee,
      situation:
          'Sam receives a new job offer starting in 5 weeks while his current contract requires 4 weeks’ written notice.',
      outcome:
          'He submits a clear resignation email listing his exact final day and completes a tidy handover before leaving.',
      takeaway:
          'Written notice establishes a fair exit date and protects future references and final pay.',
    ),
    WorkplaceScenario(
      id: 'sc-notice-empr',
      termId: 'final-settlement',
      termTitle: 'Final Settlement',
      perspective: ScenarioPerspective.employer,
      situation:
          'A departing technician returns her laptop and ID badge on her last working day.',
      outcome:
          'HR signs an equipment return receipt and sends an itemized final payslip covering last worked days, accrued leave, and approved travel expenses.',
      takeaway:
          'Prompt, itemized final settlements close employment cleanly and reduce misunderstandings.',
    ),
    WorkplaceScenario(
      id: 'sc-nda-empr',
      termId: 'confidentiality-clause',
      termTitle: 'Confidentiality & NDA',
      perspective: ScenarioPerspective.employer,
      situation:
          'A software firm prepares to exit a contractor who had access to customer pricing lists.',
      outcome:
          'The company reviews what data must be deleted or returned and reminds the contractor of ongoing confidentiality obligations.',
      takeaway:
          'Clear offboarding checklists help both sides honor confidentiality fairly.',
    ),
    WorkplaceScenario(
      id: 'sc-safety-emp',
      termId: 'health-and-safety',
      termTitle: 'Workplace Health & Safety',
      perspective: ScenarioPerspective.employee,
      situation:
          'A delivery worker notices broken steps at a loading dock carrying heavy boxes.',
      outcome:
          'He pauses using that dock, alerts nearby colleagues, and logs the hazard with his supervisor right away.',
      takeaway:
          'Speaking up about imminent safety hazards is both a protected right and a shared responsibility.',
    ),
  ];

  static List<WorkplaceScenario> forTerm(String termId) {
    return scenarios.where((s) => s.termId == termId).toList();
  }

  static List<WorkplaceScenario> forPerspective(ScenarioPerspective? perspective) {
    if (perspective == null) return scenarios;
    return scenarios.where((s) => s.perspective == perspective).toList();
  }
}
