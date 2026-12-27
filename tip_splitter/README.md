Tip Splitter
A Flutter app that splits a restaurant bill and tip fairly between friends, and keeps a history of past splits.
Features
Enter a bill amount and choose a tip percentage with a slider
Choose how many people are sharing the bill
See the tip, the total, and what each person pays
Input validation (empty or zero bill shows an error)
History tab that saves past splits on the device
Drawer menu, bottom navigation bar, and snack bar messages
Flutter concepts used
StatelessWidget and StatefulWidget
Scaffold: AppBar, Drawer, BottomNavigationBar, FloatingActionButton, SnackBar
Column and Row with MainAxis and CrossAxis alignment
TextField, ElevatedButton, MaterialButton, CheckboxListTile
Custom font (`assets/fonts`), images (`assets/images`), ClipRRect
Third-party package: `shared_preferences`
Unit and widget tests
Project structure
```
lib/
  main.dart
  models/      split_record.dart
  services/    history_service.dart
  screens/     home_screen.dart, calculator_page.dart, history_page.dart
  widgets/     app_drawer.dart, result_card.dart
  utils/       calculator.dart, format.dart
test/          widget_test.dart
```
How to run
```
flutter pub get
flutter run -d chrome
```
Run the tests
```
flutter test
```
Screenshots
Calculator	Result	History
![Calculator](screenshots/tip_calculator.png)	![Result](screenshots/tip_result.png)	![History](screenshots/tip_history.png)
Author
Christiana Idowu
