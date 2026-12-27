import 'package:flutter/material.dart';
import '../utils/calculator.dart';
import '../utils/format.dart';

class ResultCard extends StatelessWidget {
  final SplitResult result;

  const ResultCard({super.key, required this.result});

  Widget _row(BuildContext context, String label, String value,
      {bool highlight = false}) {
    final style = highlight
        ? Theme.of(context)
            .textTheme
            .headlineSmall
            ?.copyWith(fontWeight: FontWeight.bold)
        : Theme.of(context).textTheme.titleMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(value, style: style),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _row(context, 'Tip', formatMoney(result.tipAmount)),
            _row(context, 'Total', formatMoney(result.total)),
            const Divider(),
            _row(context, 'Each pays', formatMoney(result.perPerson),
                highlight: true),
          ],
        ),
      ),
    );
  }
}
