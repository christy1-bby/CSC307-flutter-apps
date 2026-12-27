import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';
import 'add_expense_screen.dart';
import 'expenses_page.dart';
import 'summary_page.dart';

/// StatefulWidget: remembers which bottom tab is selected.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  static const List<String> _titles = ['Expenses', 'Summary'];
  static const List<Widget> _pages = [ExpensesPage(), SummaryPage()];

  void _selectTab(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_currentIndex]),
        centerTitle: true,
      ),
      drawer: AppDrawer(
        onSelect: (index) {
          Navigator.pop(context); // close the drawer
          _selectTab(index);
        },
      ),
      body: SafeArea(child: _pages[_currentIndex]),
      floatingActionButton: FloatingActionButton(
        key: const Key('addFab'),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddExpenseScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _selectTab,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Expenses'),
          BottomNavigationBarItem(
              icon: Icon(Icons.pie_chart), label: 'Summary'),
        ],
      ),
    );
  }
}
