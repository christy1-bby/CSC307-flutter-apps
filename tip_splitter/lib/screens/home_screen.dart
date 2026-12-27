import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';
import 'calculator_page.dart';
import 'history_page.dart';

/// StatefulWidget: remembers which bottom tab is selected.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  int _historyVersion = 0; // changes when a split is saved

  static const List<String> _titles = ['Tip & Bill Splitter', 'History'];

  void _selectTab(int index) {
    setState(() => _currentIndex = index);
  }

  void _onSaved() {
    // A new key makes HistoryPage reload from storage.
    setState(() => _historyVersion++);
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
      // IndexedStack keeps the calculator inputs when you change tabs.
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: [
            CalculatorPage(onSaved: _onSaved),
            HistoryPage(key: ValueKey(_historyVersion)),
          ],
        ),
      ),
      floatingActionButton: _currentIndex == 0
          ? FloatingActionButton(
              key: const Key('historyFab'),
              tooltip: 'View history',
              onPressed: () => _selectTab(1),
              child: const Icon(Icons.history),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _selectTab,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.calculate), label: 'Calculator'),
          BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long), label: 'History'),
        ],
      ),
    );
  }
}
