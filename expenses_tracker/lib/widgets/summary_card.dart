import 'package:flutter/material.dart';
import '../utils/format.dart';

class SummaryCard extends StatelessWidget {
  final double total;
  final Map<String, double> byCategory;

  const SummaryCard({
    super.key,
    required this.total,
    required this.byCategory,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Total spent', style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              formatMoney(total),
              key: const Key('totalText'),
              style: theme.textTheme.headlineMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            if (byCategory.isNotEmpty) ...[
              const SizedBox(height: 12),
              // Wrap moves chips to the next line, so no overflow errors.
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: byCategory.entries
                    .map((e) => Chip(
                          label: Text(
                              '${e.key}: ₦${e.value.toStringAsFixed(0)}'),
                        ))
                    .toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
