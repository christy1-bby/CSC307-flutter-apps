import 'package:flutter/material.dart';
import '../models/split_record.dart';
import '../services/history_service.dart';
import '../utils/calculator.dart';
import '../widgets/result_card.dart';

class CalculatorPage extends StatefulWidget {
  /// Called after a split is saved, so the History tab can refresh.
  final VoidCallback onSaved;

  const CalculatorPage({super.key, required this.onSaved});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final TextEditingController _billController = TextEditingController();
  double _tipPercent = 10;
  int _people = 1;
  bool _saveToHistory = true;
  String? _error;
  SplitResult? _result;

  @override
  void dispose() {
    _billController.dispose();
    super.dispose();
  }

  Future<void> _calculate() async {
    final bill = double.tryParse(_billController.text.trim());
    if (bill == null || bill <= 0) {
      setState(() {
        _error = 'Enter a bill amount greater than 0';
        _result = null;
      });
      return;
    }

    final result = calculateSplit(
      bill: bill,
      tipPercent: _tipPercent,
      people: _people,
    );
    setState(() {
      _error = null;
      _result = result;
    });

    if (_saveToHistory) {
      final messenger = ScaffoldMessenger.of(context);
      await HistoryService.add(SplitRecord(
        bill: bill,
        tipPercent: _tipPercent,
        people: _people,
        total: result.total,
        perPerson: result.perPerson,
        date: DateTime.now(),
      ));
      if (!mounted) return;
      widget.onSaved();
      messenger
          .showSnackBar(const SnackBar(content: Text('Saved to history')));
    }
  }

  void _reset() {
    setState(() {
      _billController.clear();
      _tipPercent = 10;
      _people = 1;
      _saveToHistory = true;
      _error = null;
      _result = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      // Extra bottom padding so the floating button never hides the content.
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ClipRRect rounds the corners of the banner image.
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(
              'assets/images/banner.png',
              height: 120,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            key: const Key('billField'),
            controller: _billController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: 'Bill amount',
              prefixText: '₦ ',
              border: const OutlineInputBorder(),
              errorText: _error,
            ),
          ),
          const SizedBox(height: 20),
          Text('Tip: ${_tipPercent.round()}%',
              style: theme.textTheme.titleMedium),
          Slider(
            value: _tipPercent,
            min: 0,
            max: 30,
            divisions: 30,
            label: '${_tipPercent.round()}%',
            onChanged: (value) => setState(() => _tipPercent = value),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('People', style: theme.textTheme.titleMedium),
              Row(
                children: [
                  IconButton.filledTonal(
                    key: const Key('minusButton'),
                    onPressed:
                        _people > 1 ? () => setState(() => _people--) : null,
                    icon: const Icon(Icons.remove),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text('$_people', style: theme.textTheme.titleLarge),
                  ),
                  IconButton.filledTonal(
                    key: const Key('plusButton'),
                    onPressed: () => setState(() => _people++),
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
            ],
          ),
          CheckboxListTile(
            key: const Key('saveCheckbox'),
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            title: const Text('Save this split to history'),
            value: _saveToHistory,
            onChanged: (value) =>
                setState(() => _saveToHistory = value ?? true),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            key: const Key('calculateButton'),
            onPressed: _calculate,
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Text('Calculate'),
            ),
          ),
          const SizedBox(height: 8),
          MaterialButton(
            key: const Key('resetButton'),
            onPressed: _reset,
            child: const Text('Reset'),
          ),
          const SizedBox(height: 16),
          if (_result != null) ResultCard(result: _result!),
        ],
      ),
    );
  }
}
