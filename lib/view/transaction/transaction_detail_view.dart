import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../common/app_theme.dart';
import '../../common_widget/primary_button.dart';
import '../../data/default_categories.dart';
import '../../models/transaction_item.dart';
import '../../providers/finance_provider.dart';
import '../../utils/formatters.dart';
import '../expense/expense_form_view.dart';
import '../income/income_form_view.dart';

class TransactionDetailView extends StatelessWidget {
  final TransactionItem transaction;

  const TransactionDetailView({
    super.key,
    required this.transaction,
  });

  Future<void> _delete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete transaction?'),
        content: const Text('This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) {
      return;
    }

    final provider = context.read<FinanceProvider>();
    if (transaction.type == TransactionType.expense) {
      await provider.deleteExpense(transaction.id);
    } else {
      await provider.deleteIncome(transaction.id);
    }

    if (context.mounted) {
      Navigator.pop(context, true);
    }
  }

  Future<void> _edit(BuildContext context) async {
    final provider = context.read<FinanceProvider>();

    if (transaction.type == TransactionType.expense) {
      final expense = provider.getExpenseById(transaction.id);
      if (expense == null || !context.mounted) {
        return;
      }

      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ExpenseFormView(expense: expense),
        ),
      );
    } else {
      final income = provider.getIncomeById(transaction.id);
      if (income == null || !context.mounted) {
        return;
      }

      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => IncomeFormView(income: income),
        ),
      );
    }

    if (context.mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isExpense = transaction.type == TransactionType.expense;
    final categoryInfo = transaction.category != null
        ? DefaultCategories.infoFor(transaction.category!)
        : null;

    return Scaffold(
      backgroundColor: AppColors.background(context),
      appBar: AppBar(
        backgroundColor: AppColors.background(context),
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.primaryText(context),
          ),
        ),
        title: Text(
          isExpense ? 'Expense Details' : 'Income Details',
          style: TextStyle(
            color: AppColors.primaryText(context),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 36,
              backgroundColor:
                  isExpense ? Colors.red.withOpacity(0.15) : Colors.green.withOpacity(0.15),
              child: Icon(
                isExpense
                    ? (categoryInfo?.icon ?? Icons.arrow_upward)
                    : Icons.arrow_downward,
                color: isExpense ? Colors.red : Colors.green,
                size: 32,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              CurrencyFormatter.format(transaction.amount),
              style: TextStyle(
                color: AppColors.primaryText(context),
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              transaction.title,
              style: TextStyle(
                color: AppColors.secondaryText(context),
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 24),
            _DetailRow(
              label: 'Type',
              value: isExpense ? 'Expense' : 'Income',
            ),
            if (transaction.category != null)
              _DetailRow(
                label: 'Category',
                value: transaction.category!,
              ),
            _DetailRow(
              label: 'Date',
              value: DateFormatter.display(transaction.date),
            ),
            if (transaction.note != null && transaction.note!.isNotEmpty)
              _DetailRow(
                label: 'Note',
                value: transaction.note!,
              ),
            const SizedBox(height: 30),
            PrimaryButton(
              title: 'Edit',
              onPressed: () => _edit(context),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: () => _delete(context),
                child: const Text('Delete'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground(context),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: Text(
              label,
              style: TextStyle(
                color: AppColors.secondaryText(context),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: AppColors.primaryText(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
