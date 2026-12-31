import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:prepwise/app.dart';
import 'package:prepwise/providers/prepwise_controller.dart';

void main() {
  testWidgets('Prepwise home displays app name, welcome message, and quick menu', (tester) async {
    final controller = PrepwiseController();
    await tester.pumpWidget(PrepwiseApp(controller: controller));

    expect(find.text('Prepwise'), findsOneWidget);
    expect(find.textContaining('welcome to Prepwise!'), findsOneWidget);
    expect(find.text('Quick Menu'), findsOneWidget);
    expect(find.text('Start Quick Quiz'), findsOneWidget);
    expect(find.text('Browse Lessons'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
  });

  testWidgets('Navigation drawer menu opens and switches tabs', (tester) async {
    final controller = PrepwiseController();
    await tester.pumpWidget(PrepwiseApp(controller: controller));

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();

    expect(find.text('Learn Guide'), findsOneWidget);
    expect(find.text('Practice Studio'), findsOneWidget);
    expect(find.text('Progress Tracker'), findsOneWidget);
    expect(find.text('Dark Mode'), findsOneWidget);

    await tester.tap(find.text('Practice Studio'));
    await tester.pumpAndSettle();
    expect(find.text('Mixed Challenge'), findsOneWidget);
  });

  testWidgets('Learn tab displays lessons and filters by search query', (tester) async {
    final controller = PrepwiseController();
    await tester.pumpWidget(PrepwiseApp(controller: controller));

    await tester.tap(find.text('Learn').last);
    await tester.pumpAndSettle();

    expect(find.text('Learn Guide'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'between');
    await tester.pumpAndSettle();

    expect(find.text('1 lesson ready offline'), findsOneWidget);
    expect(find.text('In the space separating two distinct items or people'), findsOneWidget);
  });

  testWidgets('Practice tab launches mixed quiz and shows instant feedback', (tester) async {
    final controller = PrepwiseController();
    await tester.pumpWidget(PrepwiseApp(controller: controller));

    await tester.tap(find.text('Practice').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Mixed Challenge'));
    await tester.pumpAndSettle();

    expect(find.text('1/16'), findsOneWidget);
    await tester.tap(find.text('on'));
    await tester.pumpAndSettle();

    await tester.drag(find.byType(ListView).last, const Offset(0, -300));
    await tester.pumpAndSettle();

    expect(find.text('Spot on!'), findsOneWidget);
    expect(find.text('Next Question'), findsOneWidget);
  });
}
