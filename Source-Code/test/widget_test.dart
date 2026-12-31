import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:prepwise/app.dart';
import 'package:prepwise/data/preposition_data.dart';
import 'package:prepwise/models/preposition_models.dart';
import 'package:prepwise/providers/prepwise_controller.dart';
import 'package:prepwise/screens/learn_screen.dart';
import 'package:prepwise/utils/score_system.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });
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
    await tester.scrollUntilVisible(
      find.text('Dark Mode'),
      200,
      scrollable: find.descendant(of: find.byType(NavigationDrawer), matching: find.byType(Scrollable)),
    );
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

    expect(find.text('1/22'), findsOneWidget);
    await tester.tap(find.text('on'));
    await tester.pumpAndSettle();

    await tester.drag(find.byType(ListView).last, const Offset(0, -300));
    await tester.pumpAndSettle();

    expect(find.text('Correct answer!'), findsOneWidget);
    expect(find.text('Next Question'), findsOneWidget);
  });

  testWidgets('Registration validates fields and logs the user in', (tester) async {
    final controller = PrepwiseController();
    await tester.pumpWidget(PrepwiseApp(controller: controller));

    await tester.tap(find.byTooltip('Sign in or register'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Register'));
    await tester.pumpAndSettle();

    // Trigger empty validation errors
    await tester.ensureVisible(find.byKey(const ValueKey('auth_submit_button')));
    await tester.tap(find.byKey(const ValueKey('auth_submit_button')));
    await tester.pumpAndSettle();

    expect(find.text('Please enter your full name'), findsOneWidget);
    expect(find.text('Please enter your email address'), findsOneWidget);
    expect(find.text('Please enter your password'), findsOneWidget);
    expect(find.text('Please confirm your password'), findsOneWidget);

    // Fill valid registration details
    await tester.enterText(find.byKey(const ValueKey('auth_name_field')), 'Priya Sharma');
    await tester.enterText(find.byKey(const ValueKey('auth_email_field')), 'priya@example.com');
    await tester.enterText(find.byKey(const ValueKey('auth_password_field')), 'Learn1234');
    await tester.enterText(find.byKey(const ValueKey('auth_confirm_field')), 'Learn1234');
    await tester.ensureVisible(find.byKey(const ValueKey('auth_submit_button')));
    await tester.tap(find.byKey(const ValueKey('auth_submit_button')));
    await tester.pumpAndSettle();

    expect(find.textContaining('Priya!'), findsOneWidget);
    expect(controller.isLoggedIn, isTrue);
  });

  testWidgets('Login validates credentials and handles wrong password', (tester) async {
    final controller = PrepwiseController();
    await controller.registerUser(
      name: 'Arun Kumar',
      email: 'arun@example.com',
      password: 'Pass1234',
    );
    await controller.logoutUser();

    await tester.pumpWidget(PrepwiseApp(controller: controller));
    await tester.tap(find.byTooltip('Sign in or register'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const ValueKey('auth_email_field')), 'arun@example.com');
    await tester.enterText(find.byKey(const ValueKey('auth_password_field')), 'Wrong999');
    await tester.ensureVisible(find.byKey(const ValueKey('auth_submit_button')));
    await tester.tap(find.byKey(const ValueKey('auth_submit_button')));
    await tester.pumpAndSettle();

    expect(find.text('Incorrect password. Please try again.'), findsOneWidget);

    await tester.enterText(find.byKey(const ValueKey('auth_password_field')), 'Pass1234');
    await tester.ensureVisible(find.byKey(const ValueKey('auth_submit_button')));
    await tester.tap(find.byKey(const ValueKey('auth_submit_button')));
    await tester.pumpAndSettle();

    expect(find.textContaining(RegExp(r'Good (morning|afternoon|evening), Arun!')), findsOneWidget);
    expect(find.text('Welcome back, Arun!'), findsOneWidget);
    expect(controller.isLoggedIn, isTrue);
  });

  testWidgets('Dashboard displays preposition learning categories and filters', (tester) async {
    final controller = PrepwiseController();
    await tester.pumpWidget(PrepwiseApp(controller: controller));

    await tester.tap(find.text('Dashboard').last);
    await tester.pumpAndSettle();

    expect(find.text('Learning Dashboard'), findsOneWidget);
    expect(find.text('28'), findsOneWidget);
    expect(find.text('22'), findsOneWidget);
    expect(find.text('Beginner'), findsOneWidget);
    expect(find.text('Intermediate'), findsOneWidget);
    expect(find.text('Advanced'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Place'), 250, scrollable: find.byType(Scrollable).first);
    expect(find.text('Place'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Time'), 250, scrollable: find.byType(Scrollable).first);
    expect(find.text('Time'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Cause & Agent'), 250, scrollable: find.byType(Scrollable).first);
    expect(find.text('Cause & Agent'), findsOneWidget);

    await tester.drag(find.byType(ListView).first, const Offset(0, 1200));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.widgetWithText(ChoiceChip, 'Mastered'), 200, scrollable: find.byType(Scrollable).first);
    await tester.tap(find.widgetWithText(ChoiceChip, 'Mastered'));
    await tester.pumpAndSettle();
    expect(find.text('No categories in this filter'), findsOneWidget);
  });

  testWidgets('Basic Prepositions section shows simple explanation and quick cards', (tester) async {
    final controller = PrepwiseController();
    await tester.pumpWidget(PrepwiseApp(controller: controller));

    await tester.tap(find.text('Learn').last);
    await tester.pumpAndSettle();

    expect(find.text('Basic Prepositions Made Simple'), findsOneWidget);
    expect(find.text('What is a preposition?'), findsOneWidget);
    expect(find.text('Exact point / clock time'), findsOneWidget);
    expect(find.text('Inside something or in a month/year'), findsOneWidget);

    await tester.ensureVisible(find.text('Inside something or in a month/year'));
    await tester.tap(find.text('Inside something or in a month/year'));
    await tester.pumpAndSettle();
    expect(find.text('Core Rule'), findsOneWidget);
  });

  testWidgets('Place category includes behind and beside lessons', (tester) async {
    final controller = PrepwiseController();
    await tester.pumpWidget(PrepwiseApp(controller: controller));
    await tester.tap(find.text('Learn').last);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ChoiceChip, 'Place'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('beside'), 250, scrollable: find.byType(Scrollable).last);
    expect(find.text('behind'), findsOneWidget);
    expect(find.text('beside'), findsOneWidget);
  });

  testWidgets('Time category includes at, on, in, before, and after', (tester) async {
    final controller = PrepwiseController();
    await tester.pumpWidget(PrepwiseApp(controller: controller));
    await tester.tap(find.text('Learn').last);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ChoiceChip, 'Time'));
    await tester.pumpAndSettle();
    expect(find.text('at'), findsOneWidget);
    expect(find.text('on'), findsOneWidget);
    expect(find.text('in'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('after'), 250, scrollable: find.byType(Scrollable).last);
    expect(find.text('before'), findsOneWidget);
    expect(find.text('after'), findsOneWidget);
  });

  testWidgets('Direction category includes toward and out of lessons', (tester) async {
    final controller = PrepwiseController();
    await tester.pumpWidget(PrepwiseApp(controller: controller));
    await tester.tap(find.text('Learn').last);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ChoiceChip, 'Direction'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('out of'), 250, scrollable: find.byType(Scrollable).last);
    expect(find.text('toward'), findsOneWidget);
    expect(find.text('out of'), findsOneWidget);
  });

  testWidgets('Vocabulary section renders everyday words and filters by group', (tester) async {
    final controller = PrepwiseController();
    await tester.pumpWidget(PrepwiseApp(controller: controller));
    await tester.tap(find.text('Learn').last);
    await tester.pumpAndSettle();
    final learnVertical = find.descendant(
      of: find.byType(LearnScreen),
      matching: find.byWidgetPredicate((w) => w is Scrollable && w.axisDirection == AxisDirection.down),
    );
    await tester.scrollUntilVisible(find.text('Everyday Vocabulary'), 200, scrollable: learnVertical);
    expect(find.text('Everyday Vocabulary'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('good at'), 120, scrollable: learnVertical);
    expect(find.text('good at'), findsOneWidget);
    final feelingsChip = find.widgetWithText(ChoiceChip, 'Feelings');
    await Scrollable.ensureVisible(tester.element(feelingsChip), alignment: 0.5);
    await tester.pumpAndSettle();
    await tester.tap(feelingsChip);
    await tester.pumpAndSettle();
    expect(find.text('interested in'), findsOneWidget);
  });

  testWidgets('Visual Examples section renders illustrated diagrams', (tester) async {
    final controller = PrepwiseController();
    await tester.pumpWidget(PrepwiseApp(controller: controller));
    await tester.tap(find.text('Learn').last);
    await tester.pumpAndSettle();
    final learnVertical = find.descendant(
      of: find.byType(LearnScreen),
      matching: find.byWidgetPredicate((w) => w is Scrollable && w.axisDirection == AxisDirection.down),
    );
    await tester.scrollUntilVisible(find.text('Visual Examples'), 200, scrollable: learnVertical);
    expect(find.text('Visual Examples'), findsOneWidget);
    expect(find.text('Inside the box'), findsOneWidget);
  });

  testWidgets('Practice hub launches Quick 5-Q MCQ with A-D badges', (tester) async {
    final controller = PrepwiseController();
    await tester.pumpWidget(PrepwiseApp(controller: controller));
    await tester.tap(find.text('Practice').last);
    await tester.pumpAndSettle();
    expect(find.text('Quick 5-Q'), findsOneWidget);
    expect(find.text('Hard Challenge'), findsOneWidget);
    await tester.tap(find.text('Quick 5-Q'));
    await tester.pumpAndSettle();
    expect(find.text('1/5'), findsOneWidget);
    expect(find.text('A'), findsOneWidget);
    expect(find.text('B'), findsOneWidget);
    expect(find.text('C'), findsOneWidget);
    expect(find.text('D'), findsOneWidget);
  });

  testWidgets('Fill in the Blanks checks typed answers and shows hint', (tester) async {
    final controller = PrepwiseController();
    await tester.pumpWidget(PrepwiseApp(controller: controller));
    await tester.tap(find.text('Practice').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fill in the Blanks'));
    await tester.pumpAndSettle();
    expect(find.text('1/8'), findsOneWidget);
    await tester.tap(find.text('Hint'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Hint: Starts with'), findsOneWidget);
    await tester.enterText(find.byKey(const ValueKey('fill_blank_input')), 'on');
    await tester.tap(find.byKey(const ValueKey('fill_blank_check')));
    await tester.pumpAndSettle();
    expect(find.text('Correct answer!'), findsOneWidget);
    expect(find.text('CORRECT'), findsOneWidget);
  });

  testWidgets('Instant feedback shows incorrect diff when wrong answer picked', (tester) async {
    final controller = PrepwiseController();
    await tester.pumpWidget(PrepwiseApp(controller: controller));
    await tester.tap(find.text('Practice').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mixed Challenge'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('in'));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView).last, const Offset(0, -300));
    await tester.pumpAndSettle();
    expect(find.text('INCORRECT'), findsOneWidget);
    expect(find.text('You: in'), findsOneWidget);
    expect(find.text('Right: on'), findsOneWidget);
  });

  test('ScoreSystem computes points, bonuses, grades, and learner rank', () {
    final top = ScoreSystem.calculate(score: 9, total: 10);
    expect(top.basePoints, 90);
    expect(top.accuracyBonus, 25);
    expect(top.totalPoints, 115);
    expect(top.grade, 'A+');
    expect(ScoreSystem.learnerRank(200), 'Confident Learner');
  });

  testWidgets('Progress tab shows Score & Rank System card', (tester) async {
    final controller = PrepwiseController();
    await controller.toggleCompleted('place_in');
    await controller.recordQuizSession(categoryLabel: 'Mixed Practice', score: 8, total: 10);
    await tester.pumpWidget(PrepwiseApp(controller: controller));
    await tester.tap(find.text('Progress').last);
    await tester.pumpAndSettle();
    expect(find.text('Score & Rank System'), findsOneWidget);
    expect(find.text('95 XP'), findsOneWidget);
    expect(find.text('Grade: A'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Completed Lessons'), 250, scrollable: find.byType(Scrollable).last);
    expect(find.text('Completed Lessons'), findsOneWidget);
    expect(find.text('in (Place)'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Quiz Scores Summary'), 250, scrollable: find.byType(Scrollable).last);
    expect(find.text('Quiz Scores Summary'), findsOneWidget);
  });

  testWidgets('Home displays Daily Challenge card and launches 5-Q challenge', (tester) async {
    final controller = PrepwiseController();
    await tester.pumpWidget(PrepwiseApp(controller: controller));
    await tester.scrollUntilVisible(find.text('Daily Challenge'), 200, scrollable: find.byType(Scrollable).first);
    expect(find.text('Daily Challenge'), findsOneWidget);
    expect(find.text('5 Qs'), findsOneWidget);
    await tester.tap(find.text('Play'));
    await tester.pumpAndSettle();
    expect(find.text('1/5'), findsOneWidget);
  });

  testWidgets('Leaderboard ranks current user alongside demo peers', (tester) async {
    final controller = PrepwiseController();
    await controller.recordQuizSession(categoryLabel: 'Mixed Practice', score: 10, total: 10);
    await tester.pumpWidget(PrepwiseApp(controller: controller));
    await tester.tap(find.text('Progress').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Open leaderboard'));
    await tester.pumpAndSettle();
    expect(find.text('Leaderboard'), findsOneWidget);
    expect(find.text('Top Learners'), findsOneWidget);
    expect(find.textContaining('You (You)'), findsOneWidget);
  });

  testWidgets('Bookmarks screen lists saved lessons and clears them', (tester) async {
    final controller = PrepwiseController();
    await controller.toggleBookmark('place_behind');
    await tester.pumpWidget(PrepwiseApp(controller: controller));
    await tester.ensureVisible(find.text('Saved').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Saved').first);
    await tester.pumpAndSettle();
    expect(find.text('Saved Lessons (1)'), findsOneWidget);
    expect(find.text('behind'), findsOneWidget);
    await tester.tap(find.byTooltip('Clear all bookmarks'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Clear All'));
    await tester.pumpAndSettle();
    expect(find.text('No saved lessons yet'), findsOneWidget);
  });

  testWidgets('Global Search finds lessons, vocabulary, and examples', (tester) async {
    final controller = PrepwiseController();
    await tester.pumpWidget(PrepwiseApp(controller: controller));
    await tester.tap(find.byTooltip('Search lessons & examples'));
    await tester.pumpAndSettle();
    expect(find.text('Search Prepwise'), findsOneWidget);
    await tester.enterText(find.byKey(const ValueKey('global_search_input')), 'good at');
    await tester.pumpAndSettle();
    expect(find.text('Vocabulary'), findsWidgets);
    expect(find.text('good at'), findsWidgets);
    await tester.enterText(find.byKey(const ValueKey('global_search_input')), 'tunnel');
    await tester.pumpAndSettle();
    expect(find.text('Examples'), findsWidgets);
  });

  testWidgets('Profile screen displays user progress and unlocked achievements', (tester) async {
    final controller = PrepwiseController();
    await controller.registerUser(name: 'Maya Patel', email: 'maya@example.com', password: 'Pass1234');
    await controller.toggleCompleted('place_in');
    await controller.recordQuizSession(categoryLabel: 'Mixed Practice', score: 9, total: 10);
    await tester.pumpWidget(PrepwiseApp(controller: controller));
    await tester.tap(find.byTooltip('Account (Maya)'));
    await tester.pumpAndSettle();
    expect(find.text('Profile & Achievements'), findsOneWidget);
    expect(find.text('Maya Patel'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Quiz Starter'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('First Step'), findsOneWidget);
    expect(find.text('Quiz Starter'), findsOneWidget);
  });

  testWidgets('Responsive layout switches to NavigationRail on wide screens', (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final controller = PrepwiseController();
    await tester.pumpWidget(PrepwiseApp(controller: controller));
    expect(find.byKey(const ValueKey('adaptive_nav_rail')), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('Theme toggle switches between light and dark mode', (tester) async {
    final controller = PrepwiseController();
    await tester.pumpWidget(PrepwiseApp(controller: controller));
    expect(controller.isDarkMode, isFalse);
    await tester.tap(find.byTooltip('Switch to dark theme'));
    await tester.pumpAndSettle();
    expect(controller.isDarkMode, isTrue);
    expect(find.byTooltip('Switch to light theme'), findsOneWidget);
  });

  testWidgets('Full 5-Q quiz completion records session and awards XP', (tester) async {
    final controller = PrepwiseController();
    await tester.pumpWidget(PrepwiseApp(controller: controller));
    await tester.tap(find.text('Practice').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Quick 5-Q'));
    await tester.pumpAndSettle();

    for (var i = 0; i < 5; i++) {
      final optionA = find.text('A');
      await Scrollable.ensureVisible(tester.element(optionA), alignment: 0.3);
      await tester.pumpAndSettle();
      await tester.tap(optionA);
      await tester.pumpAndSettle();
      final nextFinder = find.text(i < 4 ? 'Next Question' : 'See Results');
      await tester.scrollUntilVisible(nextFinder, 200, scrollable: find.byType(Scrollable).last);
      await Scrollable.ensureVisible(tester.element(nextFinder), alignment: 0.4);
      await tester.pumpAndSettle();
      await tester.tap(nextFinder);
      await tester.pumpAndSettle();
    }

    expect(find.text('All Quizzes'), findsOneWidget);
    expect(controller.history.length, 1);
    expect(controller.history.first.categoryLabel, 'Quick 5-Q MCQ');
  });

  testWidgets('All 5 bottom tabs navigate cleanly without errors', (tester) async {
    final controller = PrepwiseController();
    await tester.pumpWidget(PrepwiseApp(controller: controller));
    for (final tab in ['Dashboard', 'Learn', 'Practice', 'Progress', 'Home']) {
      await tester.tap(find.descendant(of: find.byType(NavigationBar), matching: find.text(tab)));
      await tester.pumpAndSettle();
    }
    expect(find.text('Quick Menu'), findsOneWidget);
  });

  test('PrepositionData caches category and id lookups consistently', () {
    expect(PrepositionData.lessonById('place_in')?.word, 'in');
    expect(
      identical(
        PrepositionData.lessonsForCategory(PrepositionCategory.place),
        PrepositionData.lessonsForCategory(PrepositionCategory.place),
      ),
      isTrue,
    );
    expect(
      identical(
        PrepositionData.questionsForCategory(PrepositionCategory.time),
        PrepositionData.questionsForCategory(PrepositionCategory.time),
      ),
      isTrue,
    );
  });
}
