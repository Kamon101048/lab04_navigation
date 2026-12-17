// Widget tests for the five cases on the "Test it" slide of Lab L4.
// They are skipped in the starter so `flutter test` passes now.
// When you finish the step named in a test, change `skip: true` to
// `skip: false` (or delete the skip line) and run `flutter test`.
// (testWidgets takes a bool for skip; the step is in the comment.)
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lab04_navigation/screens/add_screen.dart';
import 'package:lab04_navigation/screens/home_screen.dart';

Future<void> pumpApp(WidgetTester tester) async {
  await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
}

/// Taps +, types [text] and presses Enter (the "done" keyboard action).
Future<void> addTask(WidgetTester tester, String text) async {
  await tester.tap(find.byIcon(Icons.add));
  await tester.pumpAndSettle();
  await tester.enterText(find.byType(TextField), text);
  await tester.testTextInput.receiveAction(TextInputAction.done);
  await tester.pumpAndSettle();
}

/// Moves the app through the real Android order of states.
void setLifecycle(WidgetTester tester, List<AppLifecycleState> states) {
  for (final s in states) {
    // ignore: invalid_use_of_protected_member
    tester.binding.handleAppLifecycleStateChanged(s);
  }
}

void main() {
  testWidgets(
    'Start: Home shows "Lab L4" and the sample task',
    (tester) async {
      await pumpApp(tester);

      expect(find.textContaining('Lab L4'), findsOneWidget);
      expect(find.text('Read T4 notes'), findsOneWidget);
    }
  );

  testWidgets(
    'Normal: + then "Lab report" then Enter adds an Open row',
    (tester) async {
      await pumpApp(tester);

      await addTask(tester, 'Lab report');

      expect(find.byType(AddScreen), findsNothing); // back on Home
      expect(find.text('Lab report'), findsOneWidget);
      expect(find.text('Open'), findsNWidgets(2));
      expect(find.byType(ListTile), findsNWidgets(2));
    }
  );

  testWidgets(
    'Boundary: only spaces then Enter stays on Add, adds nothing',
    (tester) async {
      await pumpApp(tester);

      await addTask(tester, '   ');

      expect(find.byType(AddScreen), findsOneWidget); // still on Add

      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.byType(ListTile), findsOneWidget);
    }
  );

  testWidgets(
    'Failure: back arrow with nothing typed leaves list unchanged',
    (tester) async {
      await pumpApp(tester);

      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();
      await tester.pageBack(); // pops with null
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull); // no crash
      expect(find.byType(AddScreen), findsNothing);
      expect(find.byType(ListTile), findsOneWidget);
      expect(find.text('Read T4 notes'), findsOneWidget);
    }
  );

  testWidgets(
    'Normal: tap a row then Mark done shows Done',
    (tester) async {
      await pumpApp(tester);

      await tester.tap(find.text('Read T4 notes'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Mark done'));
      await tester.pumpAndSettle();

      expect(find.text('Done'), findsOneWidget);
      expect(find.text('Open'), findsNothing);
    }
  );

  testWidgets(
    'Failure: back from Detail leaves the task Open',
    (tester) async {
      await pumpApp(tester);

      await tester.tap(find.text('Read T4 notes'));
      await tester.pumpAndSettle();
      await tester.pageBack(); // pops with null, not true
      await tester.pumpAndSettle();

      expect(find.text('Open'), findsOneWidget);
      expect(find.text('Done'), findsNothing);
    }
  );

  testWidgets(
    'Lifecycle: log reads initState, paused, dispose',
    (tester) async {
      final log = <String>[];
      final original = debugPrint;
      debugPrint = (String? message, {int? wrapWidth}) {
        if (message != null) log.add(message);
      };
      try {
        setLifecycle(tester, [AppLifecycleState.resumed]);
        await pumpApp(tester);

        // Open a row.
        await tester.tap(find.text('Read T4 notes'));
        await tester.pumpAndSettle();

        // Press Home (app to background), then reopen the app.
        setLifecycle(tester, [
          AppLifecycleState.inactive,
          AppLifecycleState.hidden,
          AppLifecycleState.paused,
        ]);
        setLifecycle(tester, [
          AppLifecycleState.hidden,
          AppLifecycleState.inactive,
          AppLifecycleState.resumed,
        ]);
        await tester.pump();

        // Go back.
        await tester.pageBack();
        await tester.pumpAndSettle();
      } finally {
        debugPrint = original; // restore before the test ends
      }

      expect(
        log.where((m) => m.startsWith('Detail:') || m.startsWith('App:')).toList(),
        ['Detail: initState', 'App: paused', 'Detail: dispose'],
      );
    }
  );
}
