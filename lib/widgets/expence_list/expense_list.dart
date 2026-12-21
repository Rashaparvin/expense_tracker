import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/expence_list/expense_item.dart';
import 'package:flutter/material.dart';

class ExpenseList extends StatelessWidget {
  const ExpenseList({
    super.key,
    required this.expenses,
    required this.onRemoveExpense,
  });

  final List<Expense> expenses;
  final void Function(Expense) onRemoveExpense;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: expenses.length,
      itemBuilder: (ctx, index) => Dismissible(
        key: ValueKey(expenses[index]),
        onDismissed: (direction) {
          // Handle the dismissal action here, e.g., remove the expense from the list
          onRemoveExpense(expenses[index]);
        },
        background: Container(
          color: Theme.of(context).colorScheme.error.withValues(alpha: 0.75),
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
        child: ExpenseItem(expenses[index]),
      ),
    );
  }
}
