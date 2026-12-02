import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:personal_planner/main.dart';

Future<void> tapVisible(WidgetTester tester, Key key) async {
  final target = find.byKey(key);
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
  await tester.tap(target);
}

void main() {
  testWidgets('empty title displays a validation error', (tester) async {
    await tester.pumpWidget(const PersonalPlannerApp());

    await tapVisible(tester, const Key('save-task-button'));
    await tester.pump();

    expect(find.text('Please enter a task title'), findsOneWidget);
    expect(find.text('Task Summary'), findsNothing);
  });

  testWidgets('valid task is passed to the summary screen', (tester) async {
    await tester.pumpWidget(const PersonalPlannerApp());

    await tester.enterText(
      find.byKey(const Key('task-title-field')),
      'Submit lab activity',
    );
    await tester.enterText(
      find.byKey(const Key('task-description-field')),
      'Review the code and attach screenshots.',
    );
    await tester.tap(find.byKey(const Key('task-priority-dropdown')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('High').last);
    await tester.pumpAndSettle();
    await tapVisible(tester, const Key('save-task-button'));
    await tester.pumpAndSettle();

    expect(find.text('Task Summary'), findsOneWidget);
    expect(find.text('Submit lab activity'), findsOneWidget);
    expect(
      find.text('Review the code and attach screenshots.'),
      findsOneWidget,
    );
    expect(find.text('High priority'), findsOneWidget);
  });

  testWidgets('task can be marked completed after confirmation', (
    tester,
  ) async {
    await tester.pumpWidget(const PersonalPlannerApp());
    await tester.enterText(
      find.byKey(const Key('task-title-field')),
      'Complete my task',
    );
    await tapVisible(tester, const Key('save-task-button'));
    await tester.pumpAndSettle();

    await tapVisible(tester, const Key('complete-task-button'));
    await tester.pumpAndSettle();
    expect(find.text('Complete this task?'), findsOneWidget);

    await tester.tap(find.byKey(const Key('confirm-complete-button')));
    await tester.pumpAndSettle();

    expect(find.text('Completed'), findsOneWidget);
    expect(find.text('Task Completed'), findsOneWidget);
  });

  testWidgets('back to edit preserves input and clear resets it', (
    tester,
  ) async {
    await tester.pumpWidget(const PersonalPlannerApp());
    await tester.enterText(
      find.byKey(const Key('task-title-field')),
      'Editable task',
    );
    await tapVisible(tester, const Key('save-task-button'));
    await tester.pumpAndSettle();

    await tapVisible(tester, const Key('back-to-edit-button'));
    await tester.pumpAndSettle();
    expect(find.text('Editable task'), findsOneWidget);

    await tester.tap(find.byKey(const Key('clear-form-button')));
    await tester.pump();

    final titleField = tester.widget<TextFormField>(
      find.byKey(const Key('task-title-field')),
    );
    expect(titleField.controller?.text, isEmpty);
    expect(find.text('Low priority'), findsOneWidget);
  });
}
