import 'package:material_ui/material_ui.dart';

import '../models/glossary_term.dart';

abstract final class GlossaryData {
  static const List<GlossaryTerm> terms = [
    // --- Contracts & Role ---
    GlossaryTerm(
      id: 'probation-period',
      term: 'Probation Period',
      shortDefinition:
          'A trial period at the start of employment during which both sides evaluate fit.',
      detailedExplanation:
          'A probation period typically lasts 1 to 6 months. While it allows the employer to assess performance and the employee to evaluate the workplace, core statutory rights such as safe conditions, agreed pay, and protection from unlawful discrimination still apply from day one.',
      category: TermCategory.contractsAndRole,
      difficulty: TermDifficulty.essential,
      exampleScenario:
          'Priya joins a design studio with a 3-month probation clause. After 6 weeks her manager holds a check-in to review her goals and confirm what is expected before confirmation.',
      employeeRights: [
        'Receive at least the agreed wage and timely payslips from day one.',
        'Work in a safe environment free from harassment or discrimination.',
        'Receive written feedback and clear performance criteria.',
      ],
      employeeResponsibilities: [
        'Attend scheduled probation reviews and ask for clarification early.',
        'Meet agreed onboarding goals and follow workplace policies.',
        'Track your probation end date and request confirmation in writing.',
      ],
      practicalGuidance: [
        'Check whether the notice period is shorter during probation and whether it can be extended.',
        'Ask which benefits (such as paid leave or insurance) begin during vs. after probation.',
      ],
      relatedTermIds: ['notice-period', 'fixed-term-contract', 'scope-of-work'],
      tags: ['trial', 'onboarding', 'confirmation', 'new job'],
    ),
    GlossaryTerm(
      id: 'fixed-term-contract',
      term: 'Fixed-Term Contract',
      shortDefinition:
          'An agreement with a specific start date and end date, or tied to a defined project.',
      detailedExplanation:
          'Unlike permanent employment, a fixed-term contract automatically concludes on a stated date unless renewed or ended earlier under its terms. Fixed-term workers generally retain core rights comparable to permanent staff doing similar work.',
      category: TermCategory.contractsAndRole,
      difficulty: TermDifficulty.essential,
      exampleScenario:
          'Daniel accepts a 12-month contract to cover a parental leave. His agreement lists the exact end date and states that either side may end it early with 30 days written notice.',
      employeeRights: [
        'Know the exact end date or project completion trigger before signing.',
        'Receive fair treatment compared with permanent staff doing similar duties.',
        'Be informed in writing if the contract will be renewed or concluded.',
      ],
      employeeResponsibilities: [
        'Keep note of renewal and notice deadlines well before the end date.',
        'Confirm whether early termination clauses allow either party to exit.',
        'Hand over work deliverables cleanly before the final day.',
      ],
      practicalGuidance: [
        'Verify whether unused leave is paid out at the end of the contract.',
        'Check if repeated renewals could change your legal status in your region.',
      ],
      relatedTermIds: ['probation-period', 'notice-period', 'independent-contractor'],
      tags: ['temporary', 'contract', 'renewal', 'project'],
    ),
    GlossaryTerm(
      id: 'scope-of-work',
      term: 'Scope of Work',
      shortDefinition:
          'The documented list of duties, deliverables, and responsibilities expected in your role.',
      detailedExplanation:
          'A clear scope of work defines what your job actually covers—and helps prevent unspoken "scope creep." Agreements often include a line about "other reasonable duties," which should still relate fairly to your position and skill level.',
      category: TermCategory.contractsAndRole,
      difficulty: TermDifficulty.essential,
      exampleScenario:
          'Maya was hired as a customer support associate. When asked to regularly manage payroll, she compares the request against her written role description and asks to discuss training or a role update.',
      employeeRights: [
        'Receive a clear written job title and summary of main duties.',
        'Be consulted before major, permanent changes are made to your role.',
        'Receive appropriate training if new responsibilities are added.',
      ],
      employeeResponsibilities: [
        'Perform agreed duties reliably and communicate when workload exceeds capacity.',
        'Flag tasks outside your role early rather than ignoring them.',
        'Keep written records when responsibilities evolve over time.',
      ],
      practicalGuidance: [
        'Read vague phrases like "any duties assigned" carefully and ask for examples during hiring.',
        'Ask how performance is measured against your scope of work.',
      ],
      relatedTermIds: ['probation-period', 'confidentiality-clause'],
      tags: ['duties', 'job description', 'role', 'responsibilities'],
    ),
    GlossaryTerm(
      id: 'independent-contractor',
      term: 'Independent Contractor',
      shortDefinition:
          'A self-employed worker hired to deliver specific outcomes rather than as an employee.',
      detailedExplanation:
          'Contractors usually control how and when they complete work, invoice for services, and handle their own taxes and benefits. Misclassification happens when someone is treated like a full-time employee without employee protections.',
      category: TermCategory.contractsAndRole,
      difficulty: TermDifficulty.intermediate,
      exampleScenario:
          'Leo invoices a startup monthly for web development. Because he is classified as a contractor, he sets his own schedule, uses his own laptop, and budgets for his own taxes and insurance.',
      employeeRights: [
        'Be paid according to the agreed invoice schedule and contract terms.',
        'Understand clearly whether you are classified as an employee or contractor.',
        'Work within the agreed deliverables without hidden unpaid requirements.',
      ],
      employeeResponsibilities: [
        'Track invoices, tax obligations, and insurance independently.',
        'Deliver agreed milestones according to the written agreement.',
        'Clarify intellectual property ownership of work you create.',
      ],
      practicalGuidance: [
        'If your hours, tools, and daily supervision are fully controlled by one company, ask whether employee status should apply.',
        'Confirm payment terms (e.g., Net 15 or Net 30) and late-payment rules in writing.',
      ],
      relatedTermIds: ['fixed-term-contract', 'intellectual-property', 'gross-vs-net-pay'],
      tags: ['freelance', 'self-employed', 'misclassification', 'invoice'],
    ),

    // --- Pay & Hours ---
    GlossaryTerm(
      id: 'gross-vs-net-pay',
      term: 'Gross vs. Net Pay',
      shortDefinition:
          'Gross pay is your total earnings before deductions; net pay is what reaches your bank.',
      detailedExplanation:
          'Job offers usually quote gross pay (annual or monthly). Net ("take-home") pay is lower because statutory taxes, social contributions, health premiums, or agreed deductions are subtracted first.',
      category: TermCategory.payAndHours,
      difficulty: TermDifficulty.essential,
      exampleScenario:
          'Arjun receives an offer for \$4,000/month gross. After \$650 in taxes and \$150 in retirement contributions, his net pay deposited into his account is \$3,200.',
      employeeRights: [
        'Receive an itemized payslip showing gross pay, every deduction, and net pay.',
        'Be protected from unauthorized deductions without written agreement or legal basis.',
        'Know your exact pay date and pay frequency in advance.',
      ],
      employeeResponsibilities: [
        'Review each payslip promptly and keep copies for your records.',
        'Report missing hours or unexplained deductions politely in writing.',
        'Submit accurate tax and bank details during onboarding.',
      ],
      practicalGuidance: [
        'Always budget living expenses around net pay, not the headline gross salary.',
        'Ask HR to break down mandatory vs. optional deductions before you sign.',
      ],
      relatedTermIds: ['payroll-deductions', 'overtime-pay', 'working-hours'],
      tags: ['salary', 'take-home', 'payslip', 'taxes', 'wage'],
    ),
    GlossaryTerm(
      id: 'overtime-pay',
      term: 'Overtime Pay',
      shortDefinition:
          'Extra pay or time off earned for working beyond standard contracted hours.',
      detailedExplanation:
          'Overtime rules specify when extra hours begin, how they are approved, and whether they are paid at a higher rate (such as 1.25x or 1.5x) or compensated as time off in lieu (TOIL).',
      category: TermCategory.payAndHours,
      difficulty: TermDifficulty.essential,
      exampleScenario:
          'Nadia normally works 40 hours per week. During a product launch she works 46 approved hours and receives 6 hours paid at 1.5 times her regular hourly rate.',
      employeeRights: [
        'Know in advance whether your role is eligible for overtime pay or TOIL.',
        'Receive accurate payment for all approved extra hours worked.',
        'Decline unsafe or unlawful excessive working hours.',
      ],
      employeeResponsibilities: [
        'Log start, end, and break times accurately.',
        'Seek prior approval when your agreement requires it for overtime.',
        'Keep a personal record of extra hours requested by a supervisor.',
      ],
      practicalGuidance: [
        'Check whether your contract includes "reasonable additional hours" without extra pay.',
        'Clarify how TOIL expires and how quickly you can redeem it.',
      ],
      relatedTermIds: ['working-hours', 'gross-vs-net-pay', 'public-holidays'],
      tags: ['extra hours', 'compensation', 'toil', 'hourly'],
    ),
    GlossaryTerm(
      id: 'payroll-deductions',
      term: 'Payroll Deductions',
      shortDefinition:
          'Amounts withheld from gross pay for taxes, benefits, or agreed items.',
      detailedExplanation:
          'Deductions fall into two main groups: mandatory (required by law, like income tax or social security) and voluntary (authorized by you, like health insurance, pension savings, or equipment purchases).',
      category: TermCategory.payAndHours,
      difficulty: TermDifficulty.intermediate,
      exampleScenario:
          'Sam notices a new \$45 deduction labeled "uniform fee" on his payslip. He checks his agreement, sees no written consent for it, and asks payroll to explain and refund it.',
      employeeRights: [
        'See every deduction clearly labeled on your payslip.',
        'Give prior written consent for non-statutory, voluntary deductions.',
        'Question errors without fear of retaliation.',
      ],
      employeeResponsibilities: [
        'Review benefit enrollment forms before authorizing recurring deductions.',
        'Notify payroll if a benefit ends or your details change.',
        'Keep old payslips and deduction consent forms.',
      ],
      practicalGuidance: [
        'Be cautious of clauses allowing employers to deduct vague "penalties" or accidental register shortages.',
        'Match year-end tax summaries against your saved payslips.',
      ],
      relatedTermIds: ['gross-vs-net-pay', 'final-settlement'],
      tags: ['withholding', 'tax', 'benefits', 'payslip'],
    ),
    GlossaryTerm(
      id: 'working-hours',
      term: 'Working Hours & Schedules',
      shortDefinition:
          'The agreed daily and weekly hours, shift patterns, and rest periods for your role.',
      detailedExplanation:
          'Clear working-hour terms state when shifts start and end, whether work is fixed or rotating, and how much advance notice is required before a schedule change.',
      category: TermCategory.payAndHours,
      difficulty: TermDifficulty.essential,
      exampleScenario:
          'Hana works a 9 AM–5 PM hybrid schedule with two remote days. Her agreement specifies core collaboration hours of 10 AM–3 PM and a 30-minute unpaid lunch break.',
      employeeRights: [
        'Know your expected weekly hours and break entitlements.',
        'Receive reasonable advance notice for roster or shift changes.',
        'Be protected by local maximum working-hour and rest-period rules.',
      ],
      employeeResponsibilities: [
        'Arrive or log in on time and communicate delays early.',
        'Record hours honestly if using a timesheet.',
        'Coordinate shift swaps through the approved process.',
      ],
      practicalGuidance: [
        'Check whether lunch breaks are paid or unpaid and how remote/on-call hours count.',
        'Ask if weekend or night-shift differentials apply.',
      ],
      relatedTermIds: ['overtime-pay', 'public-holidays', 'annual-leave'],
      tags: ['shifts', 'schedule', 'hours', 'hybrid', 'remote'],
    ),

    // --- Leave & Time Off ---
    GlossaryTerm(
      id: 'annual-leave',
      term: 'Annual Leave',
      shortDefinition:
          'Paid vacation time accrued each year to rest and recharge away from work.',
      detailedExplanation:
          'Most employment agreements specify how many paid days you earn per year, how leave accrues (monthly or upfront), how far in advance to request it, and whether unused days roll over or expire.',
      category: TermCategory.leaveAndTimeOff,
      difficulty: TermDifficulty.essential,
      exampleScenario:
          'Elena earns 1.5 paid leave days each month (18 per year). In June she books 5 days off using the leave portal, and her remaining balance updates immediately.',
      employeeRights: [
        'Accrue and take paid annual leave according to your contract and local law.',
        'Receive clear rules on blackout periods, approval timelines, and rollover limits.',
        'Receive payout for accrued unused statutory leave when employment ends.',
      ],
      employeeResponsibilities: [
        'Request leave with reasonable advance notice.',
        'Plan handovers so urgent tasks are covered while you are away.',
        'Track your leave balance to avoid losing expiring days.',
      ],
      practicalGuidance: [
        'Ask whether public holidays count separately from your annual leave balance.',
        'Clarify how many unused days can carry over into the next year.',
      ],
      relatedTermIds: ['sick-leave', 'final-settlement', 'public-holidays'],
      tags: ['vacation', 'pto', 'time off', 'holiday', 'paid leave'],
    ),
    GlossaryTerm(
      id: 'sick-leave',
      term: 'Sick Leave',
      shortDefinition:
          'Time off granted when you are ill, injured, or attending essential medical care.',
      detailedExplanation:
          'Sick leave terms outline how many paid days are available, how quickly you must inform your manager, and when a medical certificate is required (commonly after 2–3 consecutive days).',
      category: TermCategory.leaveAndTimeOff,
      difficulty: TermDifficulty.essential,
      exampleScenario:
          'Omar wakes up with a fever on Tuesday. He messages his manager before his shift starts, rests for two days, and returns Thursday without needing a doctor’s note because his policy requires one only after three days.',
      employeeRights: [
        'Take legitimate sick leave without unfair punishment.',
        'Keep personal medical diagnoses private beyond necessary certification.',
        'Receive paid sick leave if covered by your contract or statutory policy.',
      ],
      employeeResponsibilities: [
        'Notify your supervisor promptly using the agreed channel.',
        'Provide a medical note when policy or law reasonably requires it.',
        'Follow return-to-work safety guidance for contagious or serious illness.',
      ],
      practicalGuidance: [
        'Check whether sick leave starts immediately or accrues month by month.',
        'Ask if sick leave can also be used for caring for an immediate family member.',
      ],
      relatedTermIds: ['annual-leave', 'health-and-safety'],
      tags: ['illness', 'medical', 'health', 'absence'],
    ),
    GlossaryTerm(
      id: 'public-holidays',
      term: 'Public Holidays & Rest Breaks',
      shortDefinition:
          'Official recognized holidays and scheduled daily breaks during shifts.',
      detailedExplanation:
          'Employment terms clarify which public holidays are paid days off, what extra pay or substitute day applies if you must work on a holiday, and minimum meal/rest break lengths.',
      category: TermCategory.leaveAndTimeOff,
      difficulty: TermDifficulty.essential,
      exampleScenario:
          'Kai works at a clinic that stays open on a national holiday. His agreement grants either 1.5x holiday pay or a paid substitute day off within 30 days.',
      employeeRights: [
        'Receive recognized public holidays or agreed holiday compensation.',
        'Take uninterrupted rest and meal breaks as defined by law or contract.',
        'Know in advance if your role requires holiday or weekend coverage.',
      ],
      employeeResponsibilities: [
        'Confirm holiday schedules early if planning travel.',
        'Coordinate coverage fairly on shared teams.',
        'Take scheduled breaks instead of skipping them routinely.',
      ],
      practicalGuidance: [
        'Ask whether optional floating holidays are available for cultural or religious observances.',
      ],
      relatedTermIds: ['annual-leave', 'working-hours', 'overtime-pay'],
      tags: ['holidays', 'breaks', 'lunch', 'rest'],
    ),

    // --- Rights & Safety ---
    GlossaryTerm(
      id: 'health-and-safety',
      term: 'Workplace Health & Safety',
      shortDefinition:
          'Your employer’s duty to maintain a safe workplace and your role in following safety rules.',
      detailedExplanation:
          'Health and safety terms cover physical safety, protective equipment, ergonomics, emergency exits, mental well-being policies, and clear procedures for reporting hazards or accidents.',
      category: TermCategory.rightsAndSafety,
      difficulty: TermDifficulty.essential,
      exampleScenario:
          'Tessa spots a frayed power cable near a shared printer. She stops using the outlet, reports the hazard to facilities right away, and asks for a replacement.',
      employeeRights: [
        'Work in a safe environment with proper training and protective gear.',
        'Report unsafe conditions without fear of retaliation.',
        'Refuse work that presents an imminent, serious danger.',
      ],
      employeeResponsibilities: [
        'Follow safety procedures and use required equipment correctly.',
        'Report hazards, near-misses, and workplace injuries promptly.',
        'Respect coworkers’ physical and psychological safety.',
      ],
      practicalGuidance: [
        'Locate emergency exits, first-aid kits, and your safety contact during your first week.',
        'Keep written notes of any safety concern you report.',
      ],
      relatedTermIds: ['grievance-procedure', 'sick-leave', 'equal-treatment'],
      tags: ['safety', 'hazards', 'ppe', 'injury', 'ergonomics'],
    ),
    GlossaryTerm(
      id: 'equal-treatment',
      term: 'Equal Treatment & Anti-Harassment',
      shortDefinition:
          'Protection from unfair discrimination, bullying, or harassment in the workplace.',
      detailedExplanation:
          'Fair-work clauses prohibit adverse treatment based on protected characteristics such as gender, age, race, religion, disability, or pregnancy, and define zero-tolerance rules for bullying and harassment.',
      category: TermCategory.rightsAndSafety,
      difficulty: TermDifficulty.essential,
      exampleScenario:
          'A team member repeatedly sends demeaning messages in chat. Because the company handbook outlines an anti-harassment policy, the employee documents the dates and reports the behavior through the confidential HR channel.',
      employeeRights: [
        'Be treated fairly in hiring, pay, promotion, and daily work.',
        'Raise concerns about harassment or discrimination confidentially.',
        'Be protected from retaliation for reporting in good faith.',
      ],
      employeeResponsibilities: [
        'Treat colleagues, clients, and partners with professional respect.',
        'Complete workplace respect or compliance training.',
        'Speak up or follow reporting channels if you witness serious misconduct.',
      ],
      practicalGuidance: [
        'Save dates, messages, and witness names if you ever need to raise a formal complaint.',
        'Review who handles complaints if the concern involves your direct manager.',
      ],
      relatedTermIds: ['grievance-procedure', 'health-and-safety'],
      tags: ['discrimination', 'bullying', 'fairness', 'harassment', 'respect'],
    ),
    GlossaryTerm(
      id: 'grievance-procedure',
      term: 'Grievance Procedure',
      shortDefinition:
          'The formal step-by-step process for raising and resolving workplace concerns.',
      detailedExplanation:
          'A grievance procedure gives employees a structured path—usually starting with an informal conversation, followed by a written complaint, investigation meeting, outcome letter, and right to appeal.',
      category: TermCategory.rightsAndSafety,
      difficulty: TermDifficulty.intermediate,
      exampleScenario:
          'After two unanswered emails about missing commission pay, Nina follows the grievance procedure in her handbook: she sends a clear written summary to HR requesting a formal review within 10 working days.',
      employeeRights: [
        'Have formal concerns acknowledged and investigated fairly.',
        'Be accompanied by a colleague or representative where policy permits.',
        'Receive a written outcome and information on how to appeal.',
      ],
      employeeResponsibilities: [
        'Present facts clearly, calmly, and with supporting evidence.',
        'Follow confidentiality expectations during an ongoing review.',
        'Attend scheduled meetings and cooperate with fact-finding.',
      ],
      practicalGuidance: [
        'Keep communications factual and solution-focused rather than emotional.',
        'Know the external labor office or ombudsman available if internal steps fail.',
      ],
      relatedTermIds: ['equal-treatment', 'health-and-safety', 'notice-period'],
      tags: ['complaint', 'dispute', 'appeal', 'hr', 'resolution'],
    ),
    GlossaryTerm(
      id: 'confidentiality-clause',
      term: 'Confidentiality & NDA',
      shortDefinition:
          'A promise not to share sensitive company, client, or colleague information improperly.',
      detailedExplanation:
          'Confidentiality clauses (or non-disclosure agreements) protect trade secrets, customer lists, pricing, and internal systems during and after employment. They generally cannot stop you from reporting illegal conduct or discussing legally protected matters.',
      category: TermCategory.rightsAndSafety,
      difficulty: TermDifficulty.intermediate,
      exampleScenario:
          'Before leaving his role, Ravi double-checks his confidentiality clause so he knows he can list his general skills on his resume without sharing client names or proprietary source files.',
      employeeRights: [
        'Know clearly what information is considered confidential.',
        'Speak up about unlawful activity or safety violations where protected by law.',
        'Understand how long confidentiality duties last after leaving.',
      ],
      employeeResponsibilities: [
        'Store work data only on approved devices and secure platforms.',
        'Avoid sharing client or internal files on personal accounts or social media.',
        'Return or delete confidential copies when employment ends.',
      ],
      practicalGuidance: [
        'Ask permission before using project screenshots or metrics in a public portfolio.',
      ],
      relatedTermIds: ['intellectual-property', 'non-compete-clause', 'scope-of-work'],
      tags: ['nda', 'privacy', 'secrets', 'data security'],
    ),
    GlossaryTerm(
      id: 'intellectual-property',
      term: 'Intellectual Property (IP)',
      shortDefinition:
          'Rules defining who owns ideas, designs, code, or content created during your work.',
      detailedExplanation:
          'Most agreements state that work created during paid hours or using company resources belongs to the employer. Side projects done on your own time and equipment should be clearly carved out when relevant.',
      category: TermCategory.rightsAndSafety,
      difficulty: TermDifficulty.advanced,
      exampleScenario:
          'Zoe develops an educational app on weekends using her personal laptop. Before signing her new job contract, she asks HR to confirm in writing that unrelated personal projects remain her own IP.',
      employeeRights: [
        'Know which creations are assigned to the employer vs. retained by you.',
        'Request written clarification for pre-existing or unrelated personal projects.',
      ],
      employeeResponsibilities: [
        'Respect third-party copyrights and software licenses at work.',
        'Keep personal side projects separate from company time and devices.',
        'Disclose pre-existing inventions if required during onboarding.',
      ],
      practicalGuidance: [
        'Avoid overly broad wording that claims ownership of "anything conceived at any time" without a carve-out.',
      ],
      relatedTermIds: ['confidentiality-clause', 'non-compete-clause', 'independent-contractor'],
      tags: ['ownership', 'copyright', 'code', 'designs', 'side project'],
    ),

    // --- Ending Employment ---
    GlossaryTerm(
      id: 'notice-period',
      term: 'Notice Period',
      shortDefinition:
          'The advance written warning required before either side ends the employment agreement.',
      detailedExplanation:
          'Notice periods give employees time to find new work and employers time to transition duties. They commonly range from 1 week to 2 months and may differ during probation vs. permanent status.',
      category: TermCategory.endingEmployment,
      difficulty: TermDifficulty.essential,
      exampleScenario:
          'Marcus wants to accept a new role. Because his contract has a 4-week notice period, he submits a polite written resignation dated four weeks before his final day.',
      employeeRights: [
        'Receive the full agreed notice or pay in lieu of notice if let go without serious misconduct.',
        'Be paid normally and keep benefits during the notice period.',
        'Know the exact last working day in writing.',
      ],
      employeeResponsibilities: [
        'Submit notice in writing using the required channel (e.g., email to manager and HR).',
        'Continue performing duties professionally and complete a handover.',
        'Return company property by your last day.',
      ],
      practicalGuidance: [
        'Check whether notice must be mutual (same length for both employer and employee).',
        'Verify whether you can use remaining annual leave during your notice period.',
      ],
      relatedTermIds: ['probation-period', 'final-settlement', 'severance-pay'],
      tags: ['resignation', 'leaving', 'exit', 'handover'],
    ),
    GlossaryTerm(
      id: 'severance-pay',
      term: 'Severance Pay',
      shortDefinition:
          'A lump-sum or ongoing payment sometimes provided when employment ends through layoff or redundancy.',
      detailedExplanation:
          'Severance pay helps cushion the transition when a role is eliminated through no fault of the employee. Amounts often depend on length of service, local law, and company policy.',
      category: TermCategory.endingEmployment,
      difficulty: TermDifficulty.intermediate,
      exampleScenario:
          'When a regional office closes, Ben is offered 2 weeks of severance pay per year of service plus payout of his unused annual leave in exchange for signing a separation agreement.',
      employeeRights: [
        'Receive clear written calculation of any statutory or contractual severance.',
        'Have reasonable time to read a separation agreement before signing.',
        'Ask questions about how severance affects benefits or notice pay.',
      ],
      employeeResponsibilities: [
        'Read all conditions attached to a severance offer (such as confidentiality or release terms).',
        'Confirm the payout timeline and tax treatment.',
      ],
      practicalGuidance: [
        'Remember that you do not have to sign a separation agreement on the spot during a meeting.',
        'Separate what you are legally owed (earned wages, unused leave) from optional extra severance.',
      ],
      relatedTermIds: ['final-settlement', 'notice-period', 'non-compete-clause'],
      tags: ['layoff', 'redundancy', 'payout', 'separation'],
    ),
    GlossaryTerm(
      id: 'final-settlement',
      term: 'Final Settlement',
      shortDefinition:
          'The closing payment covering all remaining wages, accrued leave, and approved expenses.',
      detailedExplanation:
          'When leaving a job, your final settlement should include pay for days worked up to the last day, unused accrued statutory leave, owed bonuses/commissions, reimbursed expenses, and any applicable notice or severance pay.',
      category: TermCategory.endingEmployment,
      difficulty: TermDifficulty.essential,
      exampleScenario:
          'After resigning cleanly, Sofia checks her final payslip to confirm it includes her last 12 worked days, 4 unused leave days, and an approved \$60 travel receipt.',
      employeeRights: [
        'Receive an itemized final payslip and payment within the legal or contracted deadline.',
        'Receive owed wages, commissions, and unused accrued leave fairly.',
        'Receive an experience or employment verification letter if standard in your region.',
      ],
      employeeResponsibilities: [
        'Submit pending expense claims before your last day.',
        'Return laptops, badges, keys, and equipment with a receipt.',
        'Confirm your bank details and personal email address for tax documents.',
      ],
      practicalGuidance: [
        'Download copies of your payslips, contract, and performance reviews before losing account access.',
      ],
      relatedTermIds: ['notice-period', 'annual-leave', 'severance-pay'],
      tags: ['last paycheck', 'payout', 'exit', 'full and final'],
    ),
    GlossaryTerm(
      id: 'non-compete-clause',
      term: 'Non-Compete Clause',
      shortDefinition:
          'A restriction attempting to limit working for competitors for a time after leaving.',
      detailedExplanation:
          'Non-compete clauses vary widely in enforceability by jurisdiction. Even where allowed, they are typically restricted in duration, geography, and industry scope to remain reasonable.',
      category: TermCategory.endingEmployment,
      difficulty: TermDifficulty.advanced,
      exampleScenario:
          'A sales agreement restricts working for direct competitors within 20 miles for 6 months. Before signing, Alex asks what exact companies count as competitors.',
      employeeRights: [
        'Read and question post-employment restrictions before signing an offer.',
        'Understand whether the restriction is reasonable or even enforceable locally.',
      ],
      employeeResponsibilities: [
        'Honor valid confidentiality and non-solicitation commitments after leaving.',
        'Disclose active restrictions accurately if they could affect a future role.',
      ],
      practicalGuidance: [
        'Watch for broad bans covering an entire industry for 1–2 years without compensation.',
        'Compare non-compete clauses with narrower "non-solicitation" rules (which only restrict poaching clients or staff).',
      ],
      relatedTermIds: ['confidentiality-clause', 'intellectual-property', 'severance-pay'],
      tags: ['restriction', 'competitor', 'post-employment', 'clause'],
    ),
    GlossaryTerm(
      id: 'offer-letter',
      term: 'Offer Letter',
      shortDefinition:
          'A written summary presenting the key job terms before signing the full contract.',
      detailedExplanation:
          'An offer letter typically confirms job title, start date, base pay, work location, and any conditions such as background checks. It is normally followed by a more detailed employment agreement.',
      category: TermCategory.contractsAndRole,
      difficulty: TermDifficulty.essential,
      exampleScenario:
          'Before resigning from her current role, Leila waits until she receives and reviews a signed written offer letter confirming her salary and start date.',
      employeeRights: [
        'Receive key pay, role, and start-date details in writing before starting.',
        'Ask clarifying questions before accepting or declining.',
      ],
      employeeResponsibilities: [
        'Read the full employment contract carefully alongside the offer letter.',
        'Respond within the requested acceptance timeline.',
      ],
      practicalGuidance: [
        'Do not resign from an existing job based solely on a verbal promise.',
        'Flag any differences between the offer letter and the final agreement right away.',
      ],
      relatedTermIds: ['probation-period', 'scope-of-work', 'fixed-term-contract'],
      tags: ['job offer', 'hiring', 'start date', 'onboarding'],
    ),
    GlossaryTerm(
      id: 'at-will-employment',
      term: 'At-Will Employment',
      shortDefinition:
          'An arrangement where either employer or employee can end work at any time for a lawful reason.',
      detailedExplanation:
          'Common in certain jurisdictions, at-will employment allows ending the relationship without advance notice or stated cause—except for unlawful reasons such as discrimination or retaliation.',
      category: TermCategory.contractsAndRole,
      difficulty: TermDifficulty.intermediate,
      exampleScenario:
          'Devon reads his new US-based offer and notices an "at-will" clause. He confirms that while either side may end employment, he is still protected against discriminatory dismissal.',
      employeeRights: [
        'Remain protected against termination based on discrimination or protected reporting.',
        'Be paid promptly for all hours already worked if employment ends.',
      ],
      employeeResponsibilities: [
        'Give courteous notice when possible to maintain professional references.',
        'Review whether any written notice clause overrides default at-will rules.',
      ],
      practicalGuidance: [
        'Ask whether severance or notice applies if the role is eliminated unexpectedly.',
      ],
      relatedTermIds: ['notice-period', 'equal-treatment', 'constructive-dismissal'],
      tags: ['termination', 'employment status', 'lawful reason'],
    ),
    GlossaryTerm(
      id: 'minimum-wage',
      term: 'Minimum Wage',
      shortDefinition:
          'The lowest hourly, daily, or monthly pay an employer may legally offer for covered work.',
      detailedExplanation:
          'Minimum wage laws set a legal floor to protect workers from underpayment. Rates may vary by region, industry, age, or role classification, and cannot usually be waived by contract.',
      category: TermCategory.payAndHours,
      difficulty: TermDifficulty.essential,
      exampleScenario:
          'A part-time barista checks her city’s updated minimum wage rate at the start of the year and confirms her payslip reflects the new legal hourly floor.',
      employeeRights: [
        'Earn at least the statutory minimum wage for all hours worked.',
        'Receive accurate timekeeping and itemized pay records.',
      ],
      employeeResponsibilities: [
        'Track your shifts and report underpayments politely in writing.',
        'Verify whether training shifts or trial hours are covered by local law.',
      ],
      practicalGuidance: [
        'Check deductions carefully—excessive fees cannot push net pay below the statutory floor in many regions.',
      ],
      relatedTermIds: ['gross-vs-net-pay', 'payroll-deductions', 'overtime-pay'],
      tags: ['wage floor', 'hourly rate', 'pay rights', 'statutory'],
    ),
    GlossaryTerm(
      id: 'bonus-and-commission',
      term: 'Bonus & Commission',
      shortDefinition:
          'Variable pay earned on top of base salary for meeting targets, sales, or performance goals.',
      detailedExplanation:
          'Agreements should clearly explain whether bonuses are discretionary (at company choice) or contractual (owed automatically once written targets are hit), plus how payouts are calculated.',
      category: TermCategory.payAndHours,
      difficulty: TermDifficulty.intermediate,
      exampleScenario:
          'A sales specialist reviews her commission plan to confirm what happens to deals she closes during her notice period before leaving the company.',
      employeeRights: [
        'Receive written criteria explaining how commissions or bonuses are calculated.',
        'Be paid earned, contractual commissions accurately and on schedule.',
      ],
      employeeResponsibilities: [
        'Track your own targets, sales records, and approval emails.',
        'Review annual changes to commission plans before signing acknowledgments.',
      ],
      practicalGuidance: [
        'Clarify whether you must still be employed on the payout date to receive an earned bonus.',
      ],
      relatedTermIds: ['gross-vs-net-pay', 'final-settlement', 'scope-of-work'],
      tags: ['incentives', 'variable pay', 'sales', 'targets'],
    ),
    GlossaryTerm(
      id: 'parental-leave',
      term: 'Parental Leave',
      shortDefinition:
          'Protected time off for parents welcoming a child through birth, adoption, or fostering.',
      detailedExplanation:
          'Parental leave covers maternity, paternity, and shared caregiver leave. Terms clarify eligibility waiting periods, paid vs. unpaid duration, and the right to return to the same or comparable role.',
      category: TermCategory.leaveAndTimeOff,
      difficulty: TermDifficulty.essential,
      exampleScenario:
          'Omar notifies HR two months before his child’s expected arrival so both sides can plan coverage and confirm his paid paternity leave dates.',
      employeeRights: [
        'Take eligible parental leave without unfair treatment or dismissal.',
        'Receive clear written confirmation of pay, benefits, and return-to-work terms.',
      ],
      employeeResponsibilities: [
        'Give advance notice according to policy or local law.',
        'Coordinate handover plans and confirm your return date before leave ends.',
      ],
      practicalGuidance: [
        'Ask whether annual leave continues to accrue during parental leave.',
      ],
      relatedTermIds: ['annual-leave', 'sick-leave', 'equal-treatment'],
      tags: ['maternity', 'paternity', 'family', 'caregiver'],
    ),
    GlossaryTerm(
      id: 'compassionate-leave',
      term: 'Compassionate Leave',
      shortDefinition:
          'Short-term leave granted during a family bereavement or serious emergency.',
      detailedExplanation:
          'Also called bereavement leave, this entitlement helps employees attend funerals, handle urgent family matters, and grieve without risking their employment standing.',
      category: TermCategory.leaveAndTimeOff,
      difficulty: TermDifficulty.essential,
      exampleScenario:
          'After a sudden loss in her immediate family, Anita contacts her manager and uses three days of paid compassionate leave outlined in her handbook.',
      employeeRights: [
        'Receive clear guidance on eligibility, paid days, and emergency notice.',
        'Be treated with dignity and privacy during personal emergencies.',
      ],
      employeeResponsibilities: [
        'Notify your manager as soon as reasonably practical.',
        'Request extended annual or unpaid leave if more time is needed.',
      ],
      practicalGuidance: [
        'Check which relatives are covered under the policy and whether travel time can be added.',
      ],
      relatedTermIds: ['annual-leave', 'unpaid-leave', 'sick-leave'],
      tags: ['bereavement', 'emergency', 'family loss'],
    ),
    GlossaryTerm(
      id: 'unpaid-leave',
      term: 'Unpaid Leave',
      shortDefinition:
          'Approved time away from work during which no regular salary is paid.',
      detailedExplanation:
          'Employees may request unpaid leave for extended travel, study, or personal emergencies once paid balances are exhausted. Written approval protects your job status and return date.',
      category: TermCategory.leaveAndTimeOff,
      difficulty: TermDifficulty.intermediate,
      exampleScenario:
          'After using his annual leave, Luis asks for two extra weeks of unpaid leave to complete a family move and gets the dates and benefit rules confirmed by email.',
      employeeRights: [
        'Receive a clear written response confirming approved dates and return terms.',
        'Know how health insurance and leave accrual are affected while away.',
      ],
      employeeResponsibilities: [
        'Request unpaid leave well in advance whenever possible.',
        'Confirm your exact return-to-work date and handover duties.',
      ],
      practicalGuidance: [
        'Check whether unpaid leave pauses probation or service-length calculations.',
      ],
      relatedTermIds: ['annual-leave', 'compassionate-leave', 'working-hours'],
      tags: ['leave of absence', 'sabbatical', 'time off'],
    ),
    GlossaryTerm(
      id: 'whistleblower-protection',
      term: 'Whistleblower Protection',
      shortDefinition:
          'Legal and policy safeguards for reporting serious wrongdoing, fraud, or unsafe practices.',
      detailedExplanation:
          'Whistleblower protections aim to stop retaliation against workers who report unlawful activity, safety dangers, or financial misconduct in good faith through approved internal or regulatory channels.',
      category: TermCategory.rightsAndSafety,
      difficulty: TermDifficulty.advanced,
      exampleScenario:
          'An accountant notices falsified safety records and reports the issue confidentially through the company’s ethics hotline, relying on anti-retaliation protections.',
      employeeRights: [
        'Report serious misconduct in good faith without demotion or dismissal.',
        'Access confidential reporting channels where provided by law or policy.',
      ],
      employeeResponsibilities: [
        'Act in good faith and share accurate, factual information.',
        'Respect proper legal and confidentiality boundaries when escalating.',
      ],
      practicalGuidance: [
        'Keep a clear timeline of what you reported, to whom, and any response received.',
      ],
      relatedTermIds: ['grievance-procedure', 'confidentiality-clause', 'health-and-safety'],
      tags: ['ethics', 'retaliation', 'reporting', 'compliance'],
    ),
    GlossaryTerm(
      id: 'constructive-dismissal',
      term: 'Constructive Dismissal',
      shortDefinition:
          'When serious breaches by an employer leave an employee with no fair choice but to resign.',
      detailedExplanation:
          'Repeatedly withholding pay, drastically cutting agreed duties without consent, or ignoring severe harassment can sometimes amount to constructive dismissal rather than a voluntary resignation.',
      category: TermCategory.endingEmployment,
      difficulty: TermDifficulty.advanced,
      exampleScenario:
          'After formal written complaints about unpaid wages and major unagreed schedule cuts go ignored, a worker seeks legal advice before resigning to preserve potential claims.',
      employeeRights: [
        'Expect the employer to honor fundamental contract terms and safe treatment.',
        'Raise formal grievances and seek independent legal advice before resigning.',
      ],
      employeeResponsibilities: [
        'Document breaches clearly and usually raise the issue through internal channels first.',
        'Avoid resigning impulsively without checking local legal thresholds.',
      ],
      practicalGuidance: [
        'Because legal standards are strict, get qualified local guidance before claiming constructive dismissal.',
      ],
      relatedTermIds: ['grievance-procedure', 'at-will-employment', 'notice-period'],
      tags: ['forced resignation', 'breach', 'dispute', 'exit'],
    ),
    GlossaryTerm(
      id: 'non-solicitation-clause',
      term: 'Non-Solicitation Clause',
      shortDefinition:
          'A post-employment rule restricting attempts to recruit former colleagues or poach clients.',
      detailedExplanation:
          'Usually narrower than a non-compete clause, non-solicitation allows you to work for a competitor while limiting active outreach to specific clients or team members for a set period.',
      category: TermCategory.endingEmployment,
      difficulty: TermDifficulty.intermediate,
      exampleScenario:
          'Upon joining a new agency, Zoe complies with her 6-month non-solicitation clause by not directly pitching her former employer’s active client accounts.',
      employeeRights: [
        'Continue working in your profession without an overly broad industry ban.',
        'Know the exact duration and scope of any client or staff restriction.',
      ],
      employeeResponsibilities: [
        'Avoid copying client contact lists or confidential data when leaving.',
        'Respect reasonable, valid non-solicitation periods.',
      ],
      practicalGuidance: [
        'Clarify whether passive updates (like posting a new job on LinkedIn) are permitted.',
      ],
      relatedTermIds: ['non-compete-clause', 'confidentiality-clause', 'final-settlement'],
      tags: ['clients', 'colleagues', 'post-employment', 'restriction'],
    ),
  ];

  static const List<PracticeQuestion> questions = [
    PracticeQuestion(
      id: 'q1',
      termId: 'probation-period',
      category: TermCategory.contractsAndRole,
      scenarioContext: 'You started a new job 3 weeks ago and are on a 3-month probation.',
      prompt: 'Which statement about your probation period is TRUE?',
      options: [
        'Core rights like agreed pay, safety, and anti-discrimination still apply from day one.',
        'Your employer does not have to pay you for training days during probation.',
        'You are not allowed to ask for feedback until probation ends.',
        'Safety rules only begin once you become a permanent employee.',
      ],
      correctIndex: 0,
      explanation:
          'Probation lets both sides evaluate fit, but foundational rights—agreed wages, safe working conditions, and fair treatment—apply from your very first day.',
    ),
    PracticeQuestion(
      id: 'q2',
      termId: 'gross-vs-net-pay',
      category: TermCategory.payAndHours,
      scenarioContext: 'Your offer letter says \$3,500/month gross salary.',
      prompt: 'Which amount should you use when planning your monthly rent and bills?',
      options: [
        'Gross pay, because deductions are paid back every month.',
        'Net (take-home) pay after taxes and agreed deductions.',
        'Annual bonus divided by 12, even if not guaranteed.',
        'Your gross pay plus overtime you hope to work.',
      ],
      correctIndex: 1,
      explanation:
          'Net pay is the actual money deposited into your bank account after statutory taxes and voluntary deductions are subtracted.',
    ),
    PracticeQuestion(
      id: 'q3',
      termId: 'payroll-deductions',
      category: TermCategory.payAndHours,
      scenarioContext: 'You spot an unfamiliar \$50 "equipment fee" on your payslip.',
      prompt: 'What is the best first step to take?',
      options: [
        'Ignore it because payroll can deduct any amount they choose.',
        'Stop coming to work the next day without telling anyone.',
        'Check your signed agreement and politely ask payroll for a written explanation.',
        'Post your payslip publicly on social media to warn others.',
      ],
      correctIndex: 2,
      explanation:
          'Non-statutory deductions normally require clear written authorization. Reviewing your contract and contacting payroll in writing creates a clear, professional record.',
    ),
    PracticeQuestion(
      id: 'q4',
      termId: 'overtime-pay',
      category: TermCategory.payAndHours,
      scenarioContext: 'Your contract states a 40-hour week with approved overtime paid at 1.5x.',
      prompt: 'What protects you best before working 6 extra hours for a deadline?',
      options: [
        'Working silently and hoping your manager remembers next month.',
        'Getting written approval for the extra hours and logging them accurately.',
        'Taking the next Monday off without asking anyone.',
        'Deleting your timesheet after the project finishes.',
      ],
      correctIndex: 1,
      explanation:
          'Many agreements require prior approval for overtime. Keeping a written record and logging accurate times ensures you are properly paid or granted TOIL.',
    ),
    PracticeQuestion(
      id: 'q5',
      termId: 'annual-leave',
      category: TermCategory.leaveAndTimeOff,
      scenarioContext: 'You are leaving your job with 5 unused accrued statutory annual leave days.',
      prompt: 'What generally happens to those unused accrued leave days?',
      options: [
        'They automatically vanish whenever you resign.',
        'They are usually paid out in your final settlement or taken during notice.',
        'They are transferred to your manager.',
        'You must pay the company for unused days.',
      ],
      correctIndex: 1,
      explanation:
          'Accrued unused statutory annual leave is part of your earned entitlement and is typically paid out on exit or used with agreement during notice.',
    ),
    PracticeQuestion(
      id: 'q6',
      termId: 'sick-leave',
      category: TermCategory.leaveAndTimeOff,
      scenarioContext: 'You wake up unwell and cannot safely work your shift.',
      prompt: 'What is your key responsibility under most sick-leave policies?',
      options: [
        'Share your full private medical history in the team chat.',
        'Notify your manager promptly via the agreed channel and provide a note if required.',
        'Wait until the end of the week to mention your absence.',
        'Always find your own replacement even while hospitalized.',
      ],
      correctIndex: 1,
      explanation:
          'Prompt notification respects your team while keeping sensitive medical details private. A medical certificate is only needed when policy or law reasonably asks for one.',
    ),
    PracticeQuestion(
      id: 'q7',
      termId: 'health-and-safety',
      category: TermCategory.rightsAndSafety,
      scenarioContext: 'You discover an exposed live wire in a shared workspace.',
      prompt: 'Which action aligns with workplace health & safety guidance?',
      options: [
        'Avoid reporting it so you do not look difficult.',
        'Try to repair the electrical wiring yourself without training.',
        'Stay safe, warn nearby colleagues, and report the hazard promptly.',
        'Cover it with a rug and keep working.',
      ],
      correctIndex: 2,
      explanation:
          'Both employers and employees share responsibility for safety. Reporting hazards promptly protects everyone and should never result in retaliation.',
    ),
    PracticeQuestion(
      id: 'q8',
      termId: 'grievance-procedure',
      category: TermCategory.rightsAndSafety,
      scenarioContext: 'Informal messages about unpaid commissions have gone unanswered for two weeks.',
      prompt: 'What is the purpose of a formal grievance procedure?',
      options: [
        'To give a structured, documented path to review and resolve workplace concerns.',
        'To punish employees who ask questions about their contract.',
        'To avoid keeping any written records of disputes.',
        'To guarantee automatic dismissal for anyone involved.',
      ],
      correctIndex: 0,
      explanation:
          'A grievance procedure provides fair, step-by-step review—written summary, investigation meeting, outcome letter, and an appeal option.',
    ),
    PracticeQuestion(
      id: 'q9',
      termId: 'confidentiality-clause',
      category: TermCategory.rightsAndSafety,
      scenarioContext: 'You are updating your portfolio after finishing a client project.',
      prompt: 'How should you respect a confidentiality clause (NDA)?',
      options: [
        'Upload the client’s internal spreadsheets to show your skills.',
        'Share general skills and outcomes without exposing private data unless approved.',
        'Email company files to your personal address as a backup.',
        'Ignore the clause once you give notice.',
      ],
      correctIndex: 1,
      explanation:
          'Confidentiality duties usually continue after leaving. Describe general skills cleanly and ask written permission before sharing non-public visuals or client names.',
    ),
    PracticeQuestion(
      id: 'q10',
      termId: 'notice-period',
      category: TermCategory.endingEmployment,
      scenarioContext: 'Your agreement requires a 30-day written notice period.',
      prompt: 'When does your 30-day notice period normally begin?',
      options: [
        'On the day you first think about looking for a new job.',
        'When you submit clear written notice through the required channel.',
        'Six months before your birthday.',
        'Only after you receive a new offer letter from another company.',
      ],
      correctIndex: 1,
      explanation:
          'Putting your resignation in writing establishes an exact start date for the notice period and confirms your final working day.',
    ),
    PracticeQuestion(
      id: 'q11',
      termId: 'final-settlement',
      category: TermCategory.endingEmployment,
      scenarioContext: 'Your last day of work is this Friday.',
      prompt: 'Which practical step helps protect your final settlement?',
      options: [
        'Delete all copies of your old payslips so your inbox is clean.',
        'Submit pending expense claims, get an equipment return receipt, and download payslips.',
        'Refuse to confirm your bank details with payroll.',
        'Wait a full year before checking your final payslip.',
      ],
      correctIndex: 1,
      explanation:
          'Saving your records before losing work account access and documenting returned equipment ensures a smooth, accurate final payout.',
    ),
    PracticeQuestion(
      id: 'q12',
      termId: 'independent-contractor',
      category: TermCategory.contractsAndRole,
      scenarioContext: 'A company hires you as a contractor but sets fixed 9–5 office hours and forbids other clients.',
      prompt: 'Why is this situation worth clarifying before signing?',
      options: [
        'Because contractors normally have more paid sick leave than employees.',
        'Because it may indicate misclassification—losing employee protections while lacking contractor freedom.',
        'Because contractors never need written agreements.',
        'Because fixed hours automatically double your hourly rate.',
      ],
      correctIndex: 1,
      explanation:
          'Independent contractors typically control how and when they deliver work. Being treated like a full-time employee without employee rights or benefits can signal misclassification.',
    ),
  ];

  static const List<StudyGuide> guides = [
    StudyGuide(
      id: 'before-you-sign',
      title: 'Before You Sign',
      subtitle: '6 essentials to verify in any new job offer',
      icon: Icons.edit_document,
      summary:
          'Never rush signing a work agreement on the spot. Use this quick checklist to spot missing details or unclear clauses before day one.',
      items: [
        ChecklistItem(
          id: 'bys-1',
          title: 'Confirm job title, duties, and manager',
          detail: 'Make sure the written scope of work matches what was discussed in interviews.',
        ),
        ChecklistItem(
          id: 'bys-2',
          title: 'Check gross pay, pay date, and deductions',
          detail: 'Verify exact salary or hourly rate, pay cycle, and any non-mandatory deductions.',
        ),
        ChecklistItem(
          id: 'bys-3',
          title: 'Review working hours, location, and overtime',
          detail: 'Confirm fixed vs. flexible hours, remote expectations, breaks, and overtime rules.',
        ),
        ChecklistItem(
          id: 'bys-4',
          title: 'Read probation and notice period clauses',
          detail: 'Check probation length and ensure notice periods are fair and clear for both sides.',
        ),
        ChecklistItem(
          id: 'bys-5',
          title: 'Scan leave entitlements and benefits',
          detail: 'Note annual leave, sick days, public holidays, and when benefits take effect.',
        ),
        ChecklistItem(
          id: 'bys-6',
          title: 'Check NDA, IP, and non-compete wording',
          detail: 'Flag overly broad bans on unrelated side projects or future roles.',
        ),
      ],
      tip: 'It is completely normal and professional to ask for 24–48 hours to read an agreement carefully.',
    ),
    StudyGuide(
      id: 'reading-payslip',
      title: 'Reading Your Payslip',
      subtitle: 'Verify pay accuracy in 4 fast checks',
      icon: Icons.receipt_long_outlined,
      summary:
          'Catching payroll mistakes early is easier than fixing them months later. Run this quick check each time you get paid.',
      items: [
        ChecklistItem(
          id: 'rp-1',
          title: 'Match hours or base salary',
          detail: 'Confirm regular pay, shift differentials, and any approved overtime hours.',
        ),
        ChecklistItem(
          id: 'rp-2',
          title: 'Check every deduction line',
          detail: 'Distinguish mandatory taxes from voluntary benefits or contributions you authorized.',
        ),
        ChecklistItem(
          id: 'rp-3',
          title: 'Verify leave balance updates',
          detail: 'Confirm accrued annual or sick leave matches days you earned and used.',
        ),
        ChecklistItem(
          id: 'rp-4',
          title: 'Save a personal copy',
          detail: 'Archive PDFs in a personal folder for tax filing, rentals, or future reference.',
        ),
      ],
      tip: 'If something looks off, send a short, polite email to payroll with the payslip date and line item.',
    ),
    StudyGuide(
      id: 'rights-and-safety',
      title: 'Rights & Speaking Up',
      subtitle: 'Navigate workplace issues safely and calmly',
      icon: Icons.shield_outlined,
      summary:
          'If you face unpaid hours, unsafe conditions, or unfair treatment, following a structured process protects you.',
      items: [
        ChecklistItem(
          id: 'rs-1',
          title: 'Document facts as they happen',
          detail: 'Write down dates, times, specific quotes, and any witnesses objectively.',
        ),
        ChecklistItem(
          id: 'rs-2',
          title: 'Check your handbook policy first',
          detail: 'Look up the reporting channel, especially if the issue involves your direct manager.',
        ),
        ChecklistItem(
          id: 'rs-3',
          title: 'Start with a clear written summary',
          detail: 'State what occurred, which term or policy applies, and the resolution you are requesting.',
        ),
        ChecklistItem(
          id: 'rs-4',
          title: 'Keep copies outside work devices',
          detail: 'Only keep records you are legitimately entitled to hold for your personal protection.',
        ),
      ],
      tip: 'Staying calm, factual, and specific makes it much easier for HR or external advisors to help.',
    ),
    StudyGuide(
      id: 'leaving-smoothly',
      title: 'Leaving a Job Smoothly',
      subtitle: 'Protect your final pay and reputation',
      icon: Icons.logout_outlined,
      summary:
          'A clean, documented exit helps you receive everything you are owed and keeps professional doors open.',
      items: [
        ChecklistItem(
          id: 'ls-1',
          title: 'Confirm your exact notice period',
          detail: 'Double-check your contract and submit written notice with your proposed last day.',
        ),
        ChecklistItem(
          id: 'ls-2',
          title: 'Download your own records early',
          detail: 'Save your signed contract, payslips, tax forms, and performance reviews.',
        ),
        ChecklistItem(
          id: 'ls-3',
          title: 'Submit expenses and verify leave payout',
          detail: 'Turn in receipts before leaving and confirm unused leave in writing.',
        ),
        ChecklistItem(
          id: 'ls-4',
          title: 'Get a receipt for returned items',
          detail: 'Keep confirmation for laptops, badges, uniforms, or keys handed back.',
        ),
      ],
      tip: 'Ask for an employment verification letter and confirm the expected date of your final settlement.',
    ),
  ];

  static GlossaryTerm? findById(String id) {
    for (final term in terms) {
      if (term.id == id) return term;
    }
    return null;
  }

  static List<GlossaryTerm> termsForCategory(TermCategory category) {
    return terms.where((t) => t.category == category).toList();
  }

  static List<PracticeQuestion> questionsForCategory(TermCategory? category) {
    if (category == null) return questions;
    return questions.where((q) => q.category == category).toList();
  }

  static List<PracticeQuestion> questionsForTermIds(Set<String> termIds) {
    if (termIds.isEmpty) return [];
    return questions.where((q) => termIds.contains(q.termId)).toList();
  }
}
