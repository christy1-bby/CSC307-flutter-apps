import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tip_splitter/main.dart';
import 'package:tip_splitter/utils/calculator.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('calculateSplit works correctly', () {
    final result = calculateSplit(bill: 100, tipPercent: 10, people: 2);
    expect(result.tipAmount, 10);
    expect(result.total, 110);
    expect(result.perPerson, 55);
  });

  testWidgets('shows error when bill is empty', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('calculateButton')));
    await tester.pump();
    expect(find.text('Enter a bill amount greater than 0'), findsOneWidget);
  });

  testWidgets('shows result for a valid bill', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('billField')), '100');
    await tester.tap(find.byKey(const Key('calculateButton')));
    await tester.pumpAndSettle();
    expect(find.text('Each pays'), findsOneWidget);
  });

  testWidgets('a calculated split appears in History', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('billField')), '100');
    await tester.tap(find.byKey(const Key('calculateButton')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Bill ₦100.00'), findsOneWidget);
  });

  testWidgets('History tab is empty at the start', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.text('No history yet'), findsOneWidget);
  });

  testWidgets('drawer opens and shows About', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    expect(find.text('About'), findsOneWidget);
  });
}
