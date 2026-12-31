import 'package:material_ui/material_ui.dart';

class EmployeeRightTopic {
  const EmployeeRightTopic({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.summary,
    required this.icon,
    required this.colorValue,
    required this.yourRights,
    required this.watchOutFor,
    required this.whatToDo,
    required this.relatedTermIds,
  });

  final String id;
  final String title;
  final String subtitle;
  final String summary;
  final IconData icon;
  final int colorValue;
  final List<String> yourRights;
  final List<String> watchOutFor;
  final List<String> whatToDo;
  final List<String> relatedTermIds;

  Color get color => Color(colorValue);
}

abstract final class EmployeeRightsData {
  static const List<EmployeeRightTopic> topics = [
    EmployeeRightTopic(
      id: 'salary-rights',
      title: 'Salary & Pay Rights',
      subtitle: 'Fair wages, payslips, and lawful deductions',
      summary:
          'You are entitled to receive the wage agreed in your contract—at or above the statutory minimum—on time and with a clear breakdown of every deduction.',
      icon: Icons.payments_rounded,
      colorValue: 0xFF2D7D5F,
      yourRights: [
        'Receive at least the statutory minimum wage for all hours worked.',
        'Get an itemized payslip showing gross pay, every deduction, and net pay.',
        'Be protected from unauthorized deductions made without legal basis or written consent.',
        'Be paid earned wages, bonuses, and accrued leave on time—including at exit.',
      ],
      watchOutFor: [
        'Pay offers quoted only verbally without a written gross figure and pay date.',
        'Unexplained "penalty" or uniform deductions appearing on your payslip.',
        'Delayed or partial salary payments with no clear written schedule.',
      ],
      whatToDo: [
        'Save every monthly payslip and keep a personal log of hours worked.',
        'Ask payroll politely in writing to clarify any unfamiliar line item.',
        'Escalate unresolved underpayments through the formal grievance channel.',
      ],
      relatedTermIds: ['gross-vs-net-pay', 'minimum-wage', 'payroll-deductions', 'bonus-and-commission'],
    ),
    EmployeeRightTopic(
      id: 'working-hours-rights',
      title: 'Working Hours & Breaks',
      subtitle: 'Schedules, overtime compensation, and rest time',
      summary:
          'Your agreement should clearly set out expected daily and weekly hours, meal/rest breaks, shift-change notice, and how approved extra hours are compensated.',
      icon: Icons.schedule_rounded,
      colorValue: 0xFF0F6B78,
      yourRights: [
        'Know your standard weekly hours, shift pattern, and break entitlements.',
        'Receive overtime pay or agreed time off in lieu (TOIL) for approved extra hours.',
        'Take uninterrupted rest and meal breaks as defined by contract or law.',
        'Receive reasonable advance notice before major roster or schedule changes.',
      ],
      watchOutFor: [
        'Frequent "off-the-clock" requests before clocking in or after clocking out.',
        'Vague "unlimited extra hours" expectations without overtime or TOIL rules.',
        'Skipping mandatory rest breaks routinely due to understaffing.',
      ],
      whatToDo: [
        'Confirm overtime approval in writing before working extended hours.',
        'Keep accurate daily start, finish, and break timestamps.',
        'Raise unsustainable schedules early with your manager before burnout occurs.',
      ],
      relatedTermIds: ['working-hours', 'overtime-pay', 'public-holidays'],
    ),
    EmployeeRightTopic(
      id: 'leave-rights',
      title: 'Leave Entitlements',
      subtitle: 'Annual, sick, parental, and emergency time off',
      summary:
          'Paid and protected leave allows you to rest, recover from illness, and care for family without risking unfair treatment or losing your employment standing.',
      icon: Icons.event_available_rounded,
      colorValue: 0xFF5B5FC7,
      yourRights: [
        'Accrue and take paid annual leave under clear approval and rollover rules.',
        'Use sick leave when unwell while keeping private medical details confidential.',
        'Access eligible parental and compassionate leave without discrimination.',
        'Receive payout for accrued unused statutory annual leave when leaving a job.',
      ],
      watchOutFor: [
        'Policies that discourage taking legitimate sick or annual leave.',
        'Unclear blackout dates or unwritten rules blocking leave requests.',
        'Missing leave balance updates on your monthly payslip or portal.',
      ],
      whatToDo: [
        'Submit annual and parental leave requests early with handover plans.',
        'Notify your manager promptly when taking sick or compassionate leave.',
        'Confirm approved unpaid leave dates and return terms in writing.',
      ],
      relatedTermIds: ['annual-leave', 'sick-leave', 'parental-leave', 'compassionate-leave'],
    ),
    EmployeeRightTopic(
      id: 'workplace-rights',
      title: 'Workplace Rights & Safety',
      subtitle: 'Safety, equal treatment, and speaking up',
      summary:
          'Every worker deserves a physically and psychologically safe workplace, protection from discrimination or harassment, and a fair process for raising concerns.',
      icon: Icons.verified_user_rounded,
      colorValue: 0xFFC05621,
      yourRights: [
        'Work in a safe environment with proper training, ergonomics, and protective gear.',
        'Be treated fairly regardless of gender, age, race, religion, disability, or pregnancy.',
        'Raise safety, harassment, or ethics concerns confidentially without retaliation.',
        'Receive a fair, documented review and appeal path under a grievance procedure.',
      ],
      watchOutFor: [
        'Pressure to ignore hazards or skip safety procedures to save time.',
        'Bullying, demeaning messages, or biased decisions dismissed as "jokes."',
        'Retaliation after asking honest questions about pay, safety, or policy.',
      ],
      whatToDo: [
        'Document dates, facts, messages, and witnesses objectively as events happen.',
        'Follow your handbook’s reporting channel, especially if a manager is involved.',
        'Seek guidance from an external labor office or advisor if internal steps fail.',
      ],
      relatedTermIds: ['health-and-safety', 'equal-treatment', 'grievance-procedure', 'whistleblower-protection'],
    ),
  ];
}
