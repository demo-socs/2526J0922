import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:workterms/app.dart';
import 'package:workterms/models/glossary_term.dart';
import 'package:workterms/models/user_account.dart';
import 'package:workterms/providers/auth_controller.dart';
import 'package:workterms/providers/learning_controller.dart';
import 'package:workterms/screens/bookmarks_screen.dart';
import 'package:workterms/screens/category_detail_screen.dart';
import 'package:workterms/screens/dashboard_screen.dart';
import 'package:workterms/screens/employee_responsibilities_screen.dart';
import 'package:workterms/screens/employee_rights_screen.dart';
import 'package:workterms/screens/login_screen.dart';
import 'package:workterms/screens/practical_scenarios_screen.dart';
import 'package:workterms/screens/register_screen.dart';
import 'package:workterms/screens/work_agreement_screen.dart';
import 'package:workterms/services/employee_responsibilities_data.dart';
import 'package:workterms/services/employee_rights_data.dart';
import 'package:workterms/services/glossary_data.dart';
import 'package:workterms/services/practical_scenarios_data.dart';
import 'package:workterms/services/work_agreement_data.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('Glossary dataset has valid related term links and questions', () {
    final ids = GlossaryData.terms.map((t) => t.id).toSet();
    expect(GlossaryData.terms.length, greaterThanOrEqualTo(30));
    expect(GlossaryData.questions.length, greaterThanOrEqualTo(10));

    for (final category in GlossaryData.terms.map((t) => t.category).toSet()) {
      expect(
        GlossaryData.termsForCategory(category).length,
        greaterThanOrEqualTo(6),
        reason: 'Category ${category.label} should have at least 6 organized terms',
      );
    }

    for (final term in GlossaryData.terms) {
      for (final relId in term.relatedTermIds) {
        expect(ids.contains(relId), isTrue,
            reason: '${term.id} references missing related term $relId');
      }
    }

    for (final question in GlossaryData.questions) {
      expect(ids.contains(question.termId), isTrue,
          reason: '${question.id} references missing term ${question.termId}');
      expect(question.correctIndex, inInclusiveRange(0, question.options.length - 1));
    }
  });

  testWidgets('WorkTerms app renders navigation and supports search & saving',
      (tester) async {
    final controller = LearningController();
    await controller.load();

    await tester.pumpWidget(WorkTermsApp(controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('WorkTerms'), findsOneWidget);
    expect(find.widgetWithText(NavigationDestination, 'Glossary'), findsOneWidget);
    expect(find.widgetWithText(NavigationDestination, 'Practice'), findsOneWidget);
    expect(find.widgetWithText(NavigationDestination, 'Saved'), findsOneWidget);
    expect(find.widgetWithText(NavigationDestination, 'Guides'), findsOneWidget);

    // Open Glossary tab and search for probation.
    await tester.tap(find.widgetWithText(NavigationDestination, 'Glossary'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Probation');
    await tester.pumpAndSettle();

    expect(find.text('Probation Period'), findsOneWidget);

    // Bookmark the term and verify it shows up under Saved.
    await tester.tap(find.byTooltip('Save term').first);
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(NavigationDestination, 'Saved'));
    await tester.pumpAndSettle();

    expect(find.text('Saved (1)'), findsOneWidget);
    expect(find.text('Probation Period'), findsOneWidget);
  });

  testWidgets('Practice quiz flow evaluates answers and shows results',
      (tester) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = LearningController();
    await controller.load();

    await tester.pumpWidget(WorkTermsApp(controller: controller));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(NavigationDestination, 'Practice'));
    await tester.pumpAndSettle();

    expect(find.text('Check Your Understanding'), findsOneWidget);
    final startButton = find.textContaining('Start Quiz');
    await tester.tap(startButton);
    await tester.pumpAndSettle();

    expect(find.textContaining('Question 1 of'), findsOneWidget);
    final firstOption = find.text(GlossaryData.questions.first.options.first);
    await tester.tap(firstOption);
    await tester.pumpAndSettle();

    expect(find.text('Correct!'), findsOneWidget);
  });

  test('Controller sanitizes stale persisted IDs and clamps quiz stats', () async {
    SharedPreferences.setMockInitialValues({
      'wt_saved_terms': ['probation-period', 'removed-old-term'],
      'wt_understood_terms': ['annual-leave', 'ghost-term'],
      'wt_review_terms': ['nonexistent'],
      'wt_completed_checklist': ['bys-1', 'legacy-item'],
      'wt_best_quiz_percent': 140,
      'wt_last_quiz_percent': -10,
      'wt_quiz_attempts': -2,
    });

    final controller = LearningController();
    await controller.load();

    expect(controller.savedTermIds, {'probation-period'});
    expect(controller.understoodTermIds, {'annual-leave'});
    expect(controller.reviewTermIds, isEmpty);
    expect(controller.completedChecklistIds, {'bys-1'});
    expect(controller.bestQuizPercent, 100);
    expect(controller.lastQuizPercent, 0);
    expect(controller.quizAttempts, 0);
  });

  test('Controller resets only the selected guide checklist', () async {
    final controller = LearningController();
    await controller.load();

    final firstGuide = GlossaryData.guides.first;
    final secondGuide = GlossaryData.guides[1];

    await controller.toggleChecklistItem(firstGuide.items.first.id);
    await controller.toggleChecklistItem(secondGuide.items.first.id);
    expect(controller.checklistDoneForGuide(firstGuide), 1);
    expect(controller.checklistDoneForGuide(secondGuide), 1);

    await controller.resetGuideChecklist(firstGuide);
    expect(controller.checklistDoneForGuide(firstGuide), 0);
    expect(controller.checklistDoneForGuide(secondGuide), 1);
  });

  testWidgets('All main tabs render cleanly on compact Android screen (360x800)',
      (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = LearningController();
    await controller.load();

    await tester.pumpWidget(WorkTermsApp(controller: controller));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull,
        reason: 'Unexpected layout exception on Home tab at 360x800');

    for (final label in ['Glossary', 'Practice', 'Saved', 'Guides']) {
      await tester.tap(find.widgetWithText(NavigationDestination, label));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull,
          reason: 'Unexpected layout exception on $label tab at 360x800');
    }
  });

  testWidgets('Home screen displays welcome banner, CTA, and info cards',
      (tester) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = LearningController();
    await controller.load();

    await tester.pumpWidget(WorkTermsApp(controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to WorkTerms'), findsOneWidget);
    expect(find.text('Start Learning'), findsOneWidget);
    expect(find.text('Quick Actions'), findsOneWidget);

    await tester.drag(find.byType(ListView).first, const Offset(0, -450));
    await tester.pumpAndSettle();
    expect(find.text('Term of the Day'), findsOneWidget);
    expect(find.text('Quick Workplace Tip'), findsOneWidget);

    await tester.drag(find.byType(ListView).first, const Offset(0, 450));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start Learning'));
    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsOneWidget);
  });

  test('RegistrationValidators checks name, email, password, and confirm match', () {
    expect(RegistrationValidators.validateName(''), isNotNull);
    expect(RegistrationValidators.validateName('A'), isNotNull);
    expect(RegistrationValidators.validateName('Priya Sharma'), isNull);

    expect(RegistrationValidators.validateEmail(''), isNotNull);
    expect(RegistrationValidators.validateEmail('not-an-email'), isNotNull);
    expect(RegistrationValidators.validateEmail('priya@example.com'), isNull);

    expect(RegistrationValidators.validatePassword('short1'), isNotNull);
    expect(RegistrationValidators.validatePassword('onlyletters'), isNotNull);
    expect(RegistrationValidators.validatePassword('Secure123'), isNull);

    expect(
      RegistrationValidators.validateConfirmPassword('Mismatch1', 'Secure123'),
      isNotNull,
    );
    expect(
      RegistrationValidators.validateConfirmPassword('Secure123', 'Secure123'),
      isNull,
    );
  });

  testWidgets('RegisterScreen validates fields and shows success / error feedback',
      (tester) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final auth = AuthController();
    await auth.load();

    await tester.pumpWidget(
      MaterialApp(home: RegisterScreen(authController: auth)),
    );
    await tester.pumpAndSettle();

    // Submit empty form -> displays validation errors.
    await tester.ensureVisible(find.byKey(const Key('register_submit_button')));
    await tester.tap(find.byKey(const Key('register_submit_button')));
    await tester.pumpAndSettle();
    expect(find.text('Please enter your full name.'), findsOneWidget);
    expect(find.text('Please fix the highlighted fields and try again.'), findsOneWidget);

    // Fill valid values -> displays success banner and registered profile.
    await tester.enterText(find.byKey(const Key('register_name_field')), 'Priya Sharma');
    await tester.enterText(find.byKey(const Key('register_email_field')), 'priya@example.com');
    await tester.enterText(find.byKey(const Key('register_password_field')), 'Secure123!');
    await tester.enterText(find.byKey(const Key('register_confirm_field')), 'Secure123!');
    await tester.ensureVisible(find.byKey(const Key('register_submit_button')));
    await tester.tap(find.byKey(const Key('register_submit_button')));
    await tester.pumpAndSettle();

    expect(find.text('Account created! Welcome to WorkTerms, Priya Sharma.'), findsWidgets);
    expect(find.text('Registered Profile'), findsOneWidget);

    // Duplicate email -> displays error message.
    final duplicate = await auth.register(
      name: 'Priya Two',
      email: 'PRIYA@example.com',
      password: 'Password9',
    );
    expect(duplicate.success, isFalse);
    expect(duplicate.message, 'An account with this email is already registered.');
  });

  test('AuthController authenticates credentials and locks out repeated failures',
      () async {
    final auth = AuthController();
    await auth.load();

    final created = await auth.register(
      name: 'Arjun Patel',
      email: 'arjun@example.com',
      password: 'Password123',
    );
    expect(created.success, isTrue);
    await auth.signOut();
    expect(auth.isSignedIn, isFalse);

    // Wrong password returns generic error message with remaining attempts.
    final badPassword = await auth.signIn(
      email: 'arjun@example.com',
      password: 'WrongPassword1',
    );
    expect(badPassword.success, isFalse);
    expect(badPassword.message, contains('Invalid email or password'));

    // Unknown email returns same generic error message (prevents account enumeration).
    final unknownEmail = await auth.signIn(
      email: 'nobody@example.com',
      password: 'WrongPassword1',
    );
    expect(unknownEmail.success, isFalse);
    expect(unknownEmail.message, contains('Invalid email or password'));

    // Trigger lockout after maxFailedAttempts.
    for (var i = 2; i < AuthController.maxFailedAttempts; i++) {
      await auth.signIn(email: 'arjun@example.com', password: 'WrongPassword1');
    }
    expect(auth.isLockedOut, isTrue);

    final whileLocked = await auth.signIn(
      email: 'arjun@example.com',
      password: 'Password123',
    );
    expect(whileLocked.success, isFalse);
    expect(whileLocked.message, contains('Too many failed attempts'));
  });

  testWidgets('LoginScreen validates inputs and authenticates registered user',
      (tester) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final auth = AuthController();
    await auth.load();
    await auth.register(
      name: 'Maya Lin',
      email: 'maya@example.com',
      password: 'Password99',
    );
    await auth.signOut();

    await tester.pumpWidget(
      MaterialApp(home: LoginScreen(authController: auth)),
    );
    await tester.pumpAndSettle();

    // Empty submit shows validation errors.
    await tester.tap(find.byKey(const Key('login_submit_button')));
    await tester.pumpAndSettle();
    expect(find.text('Please enter your email address.'), findsOneWidget);
    expect(find.text('Please enter your password.'), findsOneWidget);

    // Wrong password shows error banner.
    await tester.enterText(find.byKey(const Key('login_email_field')), 'maya@example.com');
    await tester.enterText(find.byKey(const Key('login_password_field')), 'WrongPass1');
    await tester.tap(find.byKey(const Key('login_submit_button')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Invalid email or password'), findsWidgets);

    // Correct password signs in and shows success state.
    await tester.enterText(find.byKey(const Key('login_password_field')), 'Password99');
    await tester.tap(find.byKey(const Key('login_submit_button')));
    await tester.pumpAndSettle();
    expect(find.text('Signed In'), findsOneWidget);
    expect(find.text('Maya Lin'), findsOneWidget);
  });

  test('Controller tracks recently viewed terms, deduplicates, and caps at 6',
      () async {
    final controller = LearningController();
    await controller.load();

    final ids = GlossaryData.terms.take(8).map((t) => t.id).toList();
    for (final id in ids) {
      controller.recordTermViewed(id);
    }
    expect(controller.recentViewedTermIds.length, 6);
    expect(controller.recentViewedTermIds.first, ids.last);

    // Re-viewing an earlier item promotes it to the front without duplicating.
    controller.recordTermViewed(ids[4]);
    expect(controller.recentViewedTermIds.first, ids[4]);
    expect(controller.recentViewedTermIds.where((id) => id == ids[4]).length, 1);

    // Unknown IDs are ignored.
    controller.recordTermViewed('not-a-real-term');
    expect(controller.recentViewedTermIds.length, 6);
  });

  testWidgets('DashboardScreen displays categories, recent terms, and bookmarks',
      (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = LearningController();
    await controller.load();
    await controller.toggleSaved('probation-period');
    controller.recordTermViewed('annual-leave');

    await tester.pumpWidget(
      MaterialApp(home: DashboardScreen(controller: controller)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Checklist Progress'), findsOneWidget);
    expect(find.text('Legal Categories'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.drag(find.byType(ListView).first, const Offset(0, -600));
    await tester.pumpAndSettle();
    expect(find.text('Recently Viewed Terms'), findsOneWidget);
    expect(find.text('Annual Leave'), findsOneWidget);

    await tester.drag(find.byType(ListView).first, const Offset(0, -350));
    await tester.pumpAndSettle();
    expect(find.text('Bookmarks'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('Keyword search supports multi-word queries and relevance ranking', () {
    final controller = LearningController();

    // Exact title match should rank first.
    controller.setSearchQuery('notice period');
    final noticeResults = controller.filteredTerms;
    expect(noticeResults, isNotEmpty);
    expect(noticeResults.first.id, 'notice-period');

    // Multi-word query across fields finds relevant matches.
    controller.setSearchQuery('paid vacation');
    final vacationResults = controller.filteredTerms;
    expect(vacationResults.any((t) => t.id == 'annual-leave'), isTrue);

    // Non-matching query returns empty list cleanly.
    controller.setSearchQuery('xyznonexistentterm');
    expect(controller.filteredTerms, isEmpty);
  });

  testWidgets('CategoryDetailScreen displays overview, key points, and related terms',
      (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = LearningController();
    await controller.load();

    // Verify all 5 requested category labels exist.
    final shortLabels = TermCategory.values.map((c) => c.shortLabel).toSet();
    expect(shortLabels, containsAll(['Salary', 'Employment', 'Contracts', 'Leave', 'Rights']));

    await tester.pumpWidget(
      MaterialApp(
        home: CategoryDetailScreen(
          category: TermCategory.payAndHours,
          controller: controller,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Salary & Pay'), findsWidgets);
    expect(find.text('Key Things to Know'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.drag(find.byType(ListView).first, const Offset(0, -450));
    await tester.pumpAndSettle();
    expect(find.text('Related Terms'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('EmployeeRightsData covers all 4 pillars with valid term links', () {
    final ids = GlossaryData.terms.map((t) => t.id).toSet();
    final topicIds = EmployeeRightsData.topics.map((t) => t.id).toSet();
    expect(
      topicIds,
      containsAll([
        'salary-rights',
        'working-hours-rights',
        'leave-rights',
        'workplace-rights',
      ]),
    );
    for (final topic in EmployeeRightsData.topics) {
      expect(topic.yourRights, isNotEmpty);
      expect(topic.watchOutFor, isNotEmpty);
      expect(topic.whatToDo, isNotEmpty);
      for (final termId in topic.relatedTermIds) {
        expect(ids.contains(termId), isTrue,
            reason: '${topic.id} references unknown term $termId');
      }
    }
  });

  testWidgets('EmployeeRightsScreen renders cleanly on 360x800 screen',
      (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = LearningController();
    await controller.load();

    await tester.pumpWidget(
      MaterialApp(home: EmployeeRightsScreen(controller: controller)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Employee Rights'), findsOneWidget);
    expect(find.text('Salary & Pay Rights'), findsOneWidget);
    expect(find.text('Your Key Rights'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('EmployeeResponsibilitiesData covers duties, discipline, attendance & valid links',
      () {
    final ids = GlossaryData.terms.map((t) => t.id).toSet();
    final topicIds = EmployeeResponsibilitiesData.topics.map((t) => t.id).toSet();
    expect(
      topicIds,
      containsAll([
        'workplace-duties',
        'discipline-and-conduct',
        'attendance-and-punctuality',
      ]),
    );
    for (final topic in EmployeeResponsibilitiesData.topics) {
      expect(topic.expectations, isNotEmpty);
      expect(topic.examples, isNotEmpty);
      expect(topic.helpfulHabits, isNotEmpty);
      for (final termId in topic.relatedTermIds) {
        expect(ids.contains(termId), isTrue,
            reason: '${topic.id} references unknown term $termId');
      }
    }
  });

  testWidgets('EmployeeResponsibilitiesScreen renders examples on 360x800 screen',
      (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = LearningController();
    await controller.load();

    await tester.pumpWidget(
      MaterialApp(home: EmployeeResponsibilitiesScreen(controller: controller)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Employee Responsibilities'), findsOneWidget);
    expect(find.text('Workplace Duties'), findsOneWidget);
    expect(find.text('Real-World Examples'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('WorkAgreementData has valid clause content and related term links', () {
    final ids = GlossaryData.terms.map((t) => t.id).toSet();
    expect(WorkAgreementData.clauses.length, greaterThanOrEqualTo(6));
    for (final clause in WorkAgreementData.clauses) {
      expect(clause.sampleWording, isNotEmpty);
      expect(clause.plainMeaning, isNotEmpty);
      expect(clause.whatToCheck, isNotEmpty);
      expect(clause.redFlag, isNotEmpty);
      for (final termId in clause.relatedTermIds) {
        expect(ids.contains(termId), isTrue,
            reason: '${clause.id} references unknown term $termId');
      }
    }
  });

  testWidgets('WorkAgreementScreen renders sample clauses on 360x800 screen',
      (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = LearningController();
    await controller.load();

    await tester.pumpWidget(
      MaterialApp(home: WorkAgreementScreen(controller: controller)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Work Agreement Guide'), findsOneWidget);
    expect(find.text('Sample Clause'), findsOneWidget);
    expect(find.text('What It Means'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('PracticalScenariosData covers employee & employer perspectives with valid links',
      () {
    final ids = GlossaryData.terms.map((t) => t.id).toSet();
    final employeeScenarios =
        PracticalScenariosData.forPerspective(ScenarioPerspective.employee);
    final employerScenarios =
        PracticalScenariosData.forPerspective(ScenarioPerspective.employer);

    expect(employeeScenarios.length, greaterThanOrEqualTo(4));
    expect(employerScenarios.length, greaterThanOrEqualTo(4));
    for (final scenario in PracticalScenariosData.scenarios) {
      expect(ids.contains(scenario.termId), isTrue,
          reason: '${scenario.id} references unknown term ${scenario.termId}');
    }
  });

  testWidgets('PracticalScenariosScreen filters by perspective cleanly on 360x800',
      (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = LearningController();
    await controller.load();

    await tester.pumpWidget(
      MaterialApp(home: PracticalScenariosScreen(controller: controller)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Practical Scenarios'), findsOneWidget);
    expect(find.text('See Both Sides in Action'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.textContaining('Employer ('));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  test('Controller bookmark helpers filter by category, remove, and clear all',
      () async {
    final controller = LearningController();
    await controller.load();

    await controller.addBookmark('probation-period');
    await controller.addBookmark('annual-leave');
    await controller.addBookmark('does-not-exist');

    expect(controller.savedCount, 2);
    expect(controller.savedCountForCategory(TermCategory.contractsAndRole), 1);
    expect(
      controller
          .bookmarkedTermsForCategory(TermCategory.leaveAndTimeOff)
          .map((t) => t.id),
      ['annual-leave'],
    );

    await controller.removeBookmark('annual-leave');
    expect(controller.savedCount, 1);

    await controller.clearAllBookmarks();
    expect(controller.savedCount, 0);
  });

  testWidgets('BookmarksScreen displays saved terms, supports undo, and fits 360x800',
      (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = LearningController();
    await controller.load();
    await controller.addBookmark('probation-period');

    await tester.pumpWidget(
      MaterialApp(home: BookmarksScreen(controller: controller)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Bookmarks'), findsOneWidget);
    expect(find.text('Probation Period'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byTooltip('Remove bookmark').first);
    await tester.pumpAndSettle();
    expect(find.text('No bookmarks yet'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(find.text('Probation Period'), findsOneWidget);
  });
}
