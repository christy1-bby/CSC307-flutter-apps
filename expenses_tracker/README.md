# Expense Tracker

A Flutter app to record daily spending, see totals by category, and keep the data on the device.

## Features

- Add an expense with title, amount, category, and date
- Mark an expense as repeating every month
- Total spent and per-category summary
- Swipe left to delete an expense
- Data is saved on the device and still there after closing the app
- Drawer menu, bottom navigation (Expenses and Summary), and snack bar messages

## Flutter concepts used

- StatelessWidget and StatefulWidget
- Scaffold: AppBar, Drawer, BottomNavigationBar, FloatingActionButton, SnackBar
- Column and Row with MainAxis and CrossAxis alignment
- TextField and form validation, ElevatedButton, MaterialButton, CheckboxListTile
- Custom font (`assets/fonts`), images (`assets/images`), ClipRRect
- Third-party packages: `provider` (state management) and `shared_preferences` (local storage)
- Widget and unit tests

## Project structure

```
lib/
  main.dart
  models/      expense.dart
  providers/   expense_provider.dart
  screens/     home_screen.dart, expenses_page.dart, summary_page.dart, add_expense_screen.dart
  widgets/     app_drawer.dart, expense_tile.dart, summary_card.dart
  utils/       format.dart
test/          widget_test.dart
```

## How to run

```
flutter pub get
flutter run -d chrome
```

## Run the tests

```
flutter test
```

## Screenshots

| Expenses | Add expense | Summary |
| --- | --- | --- |
| ![Expenses](screenshots/expense_list.png) | ![Add](screenshots/expense_add.png) | ![Summary](screenshots/expense_summary.png) |

## Author

Christiana Idowu
