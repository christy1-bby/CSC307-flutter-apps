import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:expense_tracker/main.dart';
import 'package:expense_tracker/models/expense.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('Expense survives a toJson/fromJson round trip', () {
    final expense = Expense(
      id: '1',
      title: 'Lunch',
      amount: 1500,
      category: 'Food',
      date: DateTime(2026, 12, 20),
      recurring: true,
    );
    final copy = Expense.fromJson(expense.toJson());
    expect(copy.title, 'Lunch');
    expect(copy.amount, 1500);
    expect(copy.category, 'Food');
    expect(copy.date, DateTime(2026, 12, 20));
    expect(copy.recurring, true);
  });

  testWidgets('shows empty state at start', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.text('No expenses yet'), findsOneWidget);
  });

  testWidgets('validation errors show for an empty form', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('addFab')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('saveButton')));
    await tester.pump();
    expect(find.text('Enter a title'), findsOneWidget);
    expect(find.text('Enter an amount greater than 0'), findsOneWidget);
  });

  testWidgets('adding an expense shows it in the list', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('addFab')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('titleField')), 'Lunch');
    await tester.enterText(find.byKey(const Key('amountField')), '1500');
    await tester.tap(find.byKey(const Key('saveButton')));
    await tester.pumpAndSettle();
    expect(find.text('Lunch'), findsOneWidget);
    expect(find.text('₦1500.00'), findsWidgets);
  });

  testWidgets('bottom navigation switches to the Summary page',
      (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Summary'));
    await tester.pumpAndSettle();
    expect(find.text('By category'), findsOneWidget);
  });

  testWidgets('drawer opens and shows About', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    expect(find.text('About'), findsOneWidget);
  });
}
