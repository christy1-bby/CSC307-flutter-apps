import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../utils/format.dart';

class ExpenseTile extends StatelessWidget {
  final Expense expense;

  const ExpenseTile({super.key, required this.expense});

  IconData _iconFor(String category) {
    switch (category) {
      case 'Food':
        return Icons.restaurant;
      case 'Transport':
        return Icons.directions_bus;
      case 'Airtime & Data':
        return Icons.phone_android;
      case 'School':
        return Icons.school;
      case 'Entertainment':
        return Icons.movie;
      default:
        return Icons.receipt_long;
    }
  }

  @override
  Widget build(BuildContext context) {
    final repeat = expense.recurring ? ' • Monthly' : '';
    return ListTile(
      leading: CircleAvatar(child: Icon(_iconFor(expense.category))),
      title: Text(expense.title),
      subtitle: Text(
          '${expense.category} • ${formatDate(expense.date)}$repeat'),
      trailing: Text(
        formatMoney(expense.amount),
        style: Theme.of(context)
            .textTheme
            .titleMedium
            ?.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }
}
