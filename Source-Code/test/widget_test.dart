import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:workterms/app.dart';
import 'package:workterms/providers/learning_controller.dart';
import 'package:workterms/services/glossary_data.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('Glossary dataset has valid related term links and questions', () {
    final ids = GlossaryData.terms.map((t) => t.id).toSet();
    expect(GlossaryData.terms.length, greaterThanOrEqualTo(18));
    expect(GlossaryData.questions.length, greaterThanOrEqualTo(10));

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
}
