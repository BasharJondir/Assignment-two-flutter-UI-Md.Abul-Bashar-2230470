import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:assignment_2_mobile_app/main.dart';
import 'package:assignment_2_mobile_app/theme/app_theme.dart';

void main() {
  testWidgets('App renders Home, Tasks, Profile (with working Dark Mode), and Progress with interactive notifications, date and week navigation',
      (WidgetTester tester) async {
    await tester.pumpWidget(const StudentApp());
    await tester.pumpAndSettle();

    // 1. HOME SCREEN - INITIAL STATE (Today: Friday 13)
    expect(find.text('Md.Abul Bashar'), findsOneWidget);
    expect(find.text('AB'), findsOneWidget);
    expect(find.text("Good morning,"), findsOneWidget);
    expect(find.text("TODAY'S STUDY GOAL"), findsOneWidget);
    expect(find.text("2h 15m"), findsOneWidget);
    expect(find.text("Due soon"), findsOneWidget);
    expect(find.text("Today's classes"), findsOneWidget);

    // Test Notification Icon Tap
    final notifButton = find.byTooltip('Notifications');
    expect(notifButton, findsOneWidget);
    await tester.tap(notifButton);
    await tester.pumpAndSettle();

    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Mark all as read'), findsOneWidget);
    await tester.tap(find.text('Mark all as read'));
    await tester.pumpAndSettle();

    // Close notifications bottom sheet
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();

    // Test Changing Date to Thursday 12
    await tester.tap(find.text('12'));
    await tester.pumpAndSettle();

    expect(find.text("THURSDAY'S STUDY GOAL"), findsOneWidget);
    expect(find.text("2h 00m"), findsOneWidget);
    expect(find.text("Thursday's classes"), findsOneWidget);

    // Switch back to Friday 13 (Today)
    await tester.tap(find.text('13'));
    await tester.pumpAndSettle();
    expect(find.text("TODAY'S STUDY GOAL"), findsOneWidget);
    expect(find.text("Today's classes"), findsOneWidget);

    // 2. NAVIGATE TO TASKS
    await tester.tap(find.text('Tasks'));
    await tester.pumpAndSettle();

    expect(find.text("TODAY · FRI, 13 NOV"), findsOneWidget);
    expect(find.text("TOMORROW · SAT, 14 NOV"), findsOneWidget);
    expect(find.text("Lab 6: Navigation and routing"), findsOneWidget);
    expect(find.text("Read chapter 7: Normalization"), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsOneWidget);

    // Test Add New Task Modal Interface
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    expect(find.text("Add New Task"), findsOneWidget);
    expect(find.text("Task Title"), findsOneWidget);
    expect(find.text("Course"), findsOneWidget);
    expect(find.text("Due Time"), findsOneWidget);
    expect(find.text("Priority"), findsOneWidget);
    expect(find.text("Schedule For"), findsOneWidget);
    expect(find.text("Today (Fri, 13 Nov)"), findsOneWidget);
    expect(find.text("Tomorrow (Sat, 14 Nov)"), findsOneWidget);
    expect(find.text("Future Date"), findsOneWidget);
    expect(find.text("Save Task"), findsOneWidget);

    // Close Add New Task modal
    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();

    // 3. NAVIGATE TO PROFILE
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    // Test Settings Icon Tap
    final settingsButton = find.byTooltip('Settings');
    expect(settingsButton, findsOneWidget);
    await tester.tap(settingsButton);
    await tester.pumpAndSettle();

    expect(find.text('Settings & Preferences'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Personal details'), findsOneWidget);
    expect(find.text('2230470'), findsWidgets);
    expect(find.text('2230470@iub.edu.bd'), findsOneWidget);
    expect(find.text('01770327013'), findsOneWidget);
    expect(find.text('Computer Science and Engineering (CSE)'), findsOneWidget);
    expect(find.text('12th Semester'), findsOneWidget);
    expect(find.text('Preferences'), findsOneWidget);
    expect(find.text('Dark mode'), findsOneWidget);
    expect(find.text('Log out'), findsOneWidget);

    // Test Dark Mode Toggle
    expect(themeModeNotifier.value, ThemeMode.light);
    await tester.drag(find.byType(SingleChildScrollView).first, const Offset(0, -450));
    await tester.pumpAndSettle();

    final darkModeSwitch = find.descendant(
      of: find.widgetWithText(Row, 'Dark mode'),
      matching: find.byType(Switch),
    );
    await tester.tap(darkModeSwitch);
    await tester.pumpAndSettle();
    expect(themeModeNotifier.value, ThemeMode.dark);

    // 4. NAVIGATE TO PROGRESS
    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();

    expect(find.text("This week · 9 to 15 Nov"), findsOneWidget);
    expect(find.text("Studied"), findsOneWidget);
    expect(find.text("Tasks done"), findsOneWidget);
    expect(find.text("Streak"), findsOneWidget);
    expect(find.text("9h 21m of 12h goal"), findsOneWidget);
    expect(find.text("CSE 464 · Mobile Dev"), findsOneWidget);
    expect(find.text("72%"), findsOneWidget);
    expect(find.text("CSE 303 · Databases"), findsOneWidget);
    expect(find.text("58%"), findsOneWidget);
    expect(find.text("MAT 212 · Linear Algebra"), findsOneWidget);
    expect(find.text("84%"), findsOneWidget);

    // Test Week Navigation (< Previous week)
    final prevButton = find.byTooltip('Previous week');
    expect(prevButton, findsOneWidget);
    await tester.tap(prevButton);
    await tester.pumpAndSettle();

    expect(find.text("Past week · 2 to 8 Nov"), findsOneWidget);
    expect(find.text("8h 10m of 12h goal"), findsOneWidget);

    // Test Week Navigation (> Next week)
    final nextButton = find.byTooltip('Next week');
    expect(nextButton, findsOneWidget);
    await tester.tap(nextButton);
    await tester.pumpAndSettle();

    expect(find.text("This week · 9 to 15 Nov"), findsOneWidget);
    expect(find.text("9h 21m of 12h goal"), findsOneWidget);
  });
}
