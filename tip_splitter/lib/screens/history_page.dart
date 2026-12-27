import 'package:flutter/material.dart';
import '../models/split_record.dart';
import '../services/history_service.dart';
import '../utils/format.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  List<SplitRecord>? _records;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final records = await HistoryService.load();
    if (!mounted) return;
    setState(() => _records = records);
  }

  Future<void> _clear() async {
    final messenger = ScaffoldMessenger.of(context);
    await HistoryService.clear();
    await _load();
    messenger.showSnackBar(const SnackBar(content: Text('History cleared')));
  }

  @override
  Widget build(BuildContext context) {
    final records = _records;
    if (records == null) return const SizedBox.shrink(); // still loading
    if (records.isEmpty) {
      return const Center(child: Text('No history yet'));
    }
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: records.length,
            itemBuilder: (context, index) {
              final r = records[index];
              return ListTile(
                leading: CircleAvatar(child: Text('${r.people}')),
                title: Text(
                    'Bill ${formatMoney(r.bill)} • ${r.tipPercent.round()}% tip'),
                subtitle: Text(
                    '${formatDate(r.date)} • Total ${formatMoney(r.total)}'),
                trailing: Text(
                  '${formatMoney(r.perPerson)} each',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton.icon(
            key: const Key('clearButton'),
            onPressed: _clear,
            icon: const Icon(Icons.delete_outline),
            label: const Text('Clear history'),
          ),
        ),
      ],
    );
  }
}
