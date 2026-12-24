import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/app/app.dart';
import 'package:morning_momentum/core/models/morning_plan.dart';
import 'package:morning_momentum/core/utils/time_math.dart';

void main() {
  group('TimeMath & MorningPlan', () {
    test('calculates leave-door and wake-up times backward from arrival', () {
      const plan = MorningPlan(
        id: 'test',
        label: 'Test',
        targetArrival: TimeOfDay(hour: 9, minute: 0),
        commuteMinutes: 30,
        bufferMinutes: 10,
        totalPrepMinutes: 50,
      );

      expect(plan.leaveDoorTime, const TimeOfDay(hour: 8, minute: 20));
      expect(plan.wakeUpTime, const TimeOfDay(hour: 7, minute: 30));
      expect(plan.totalLeadMinutes, 90);
    });

    test('wraps cleanly across midnight', () {
      final result = TimeMath.subtractMinutes(
        const TimeOfDay(hour: 0, minute: 15),
        30,
      );
      expect(result, const TimeOfDay(hour: 23, minute: 45));
    });
  });

  testWidgets('All 5 bottom navigation items work correctly', (tester) async {
    await tester.pumpWidget(const MorningMomentumApp());

    // 1. Home
    expect(find.text('Morning Momentum'), findsOneWidget);
    expect(find.text('Wake up at'), findsOneWidget);

    // 2. Plans
    await tester.tap(find.text('Plans'));
    await tester.pumpAndSettle();
    expect(find.text('Travel & cushion'), findsOneWidget);
    expect(find.text('Preparation schedule'), findsOneWidget);

    // 3. Create (add a new prep step and verify it appears in Plans)
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();
    expect(find.text('Create preparation step'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Meditate 10m');
    await tester.tap(find.text('Add to morning plan'));
    await tester.pumpAndSettle();

    // Verify created step shows up in Plans
    await tester.tap(find.text('Plans'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Meditate 10m'), 200);
    expect(find.text('Meditate 10m'), findsOneWidget);

    // 4. Reports
    await tester.tap(find.text('Reports'));
    await tester.pumpAndSettle();
    expect(find.text('On-time streak'), findsOneWidget);
    expect(find.text('Punctuality report'), findsOneWidget);

    // 5. Profile
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Appearance'), findsOneWidget);
    expect(find.text('Milestone reminders'), findsOneWidget);

    // Back to Home
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Wake up at'), findsOneWidget);
  });
}
