import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rainwater_calculator/app.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Onboarding introduces the worry window and action planning', (
    tester,
  ) async {
    _usePhoneViewport(tester);
    await tester.pumpWidget(const WorryWindowApp());
    await tester.pumpAndSettle();

    expect(find.text('Welcome to\nWorryWindow'), findsOneWidget);
    expect(find.text('1 of 4'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Not now doesn’t\nmean never.'), findsOneWidget);
    expect(find.textContaining('15-minute worry window'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Make room for\nwhat matters.'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Choose what\ncomes next.'), findsOneWidget);
    await tester.tap(find.text('I can take one small step'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Let’s begin'));
    await tester.pumpAndSettle();
    expect(
      find.text('Give your worries\na little breathing room.'),
      findsOneWidget,
    );
  });

  testWidgets('Completed onboarding stays completed after app restart', (
    tester,
  ) async {
    _usePhoneViewport(tester);
    final preferences = await SharedPreferences.getInstance();
    await tester.pumpWidget(WorryWindowApp(preferences: preferences));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(preferences.getBool('onboarding_completed'), isTrue);
    expect(
      find.text('Give your worries\na little breathing room.'),
      findsOneWidget,
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(WorryWindowApp(preferences: preferences));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to\nWorryWindow'), findsNothing);
    expect(find.text('WorryWindow'), findsOneWidget);
  });

  testWidgets('WorryWindow renders its navigation and home screen', (
    tester,
  ) async {
    _usePhoneViewport(tester);
    await _pumpCompletedApp(tester);
    expect(find.text('WorryWindow'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Journal'), findsOneWidget);
    expect(find.text('Calm'), findsWidgets);
    expect(find.text('My journey'), findsOneWidget);
  });

  testWidgets('Journal accepts and shows a worry note', (tester) async {
    _usePhoneViewport(tester);
    await _pumpCompletedApp(tester);
    await tester.tap(find.text('Journal'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Make a little space'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextField),
      'I have a lot on my mind today.',
    );
    await tester.tap(find.text('Leave it here'));
    await tester.pumpAndSettle();
    expect(find.text('I have a lot on my mind today.'), findsOneWidget);
    await tester.tap(find.text('My journey'));
    await tester.pumpAndSettle();
    expect(find.text('1 thought shared'), findsOneWidget);
  });

  testWidgets('Calm screen starts and stops the breathing exercise', (
    tester,
  ) async {
    _usePhoneViewport(tester);
    await _pumpCompletedApp(tester);
    await tester.tap(find.byIcon(Icons.spa_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start a breathing pause'));
    await tester.pump();
    expect(find.text('Finish breathing'), findsOneWidget);
    await tester.tap(find.text('Finish breathing'));
    await tester.pump();
    expect(find.text('Start a breathing pause'), findsOneWidget);
  });
}

Future<void> _pumpCompletedApp(WidgetTester tester) async {
  final preferences = await SharedPreferences.getInstance();
  await preferences.setBool('onboarding_completed', true);
  await tester.pumpWidget(WorryWindowApp(preferences: preferences));
  await tester.pumpAndSettle();
}

void _usePhoneViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(400, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}
