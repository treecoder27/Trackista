import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../common/app_theme.dart';
import '../../common/color_extension.dart';
import '../../common_widget/primary_button.dart';
import '../../common_widget/round_textfield.dart';
import '../../data/default_categories.dart';
import '../../models/expense.dart';
import '../../providers/finance_provider.dart';
import '../../utils/formatters.dart';

class ExpenseFormView extends StatefulWidget {
  final Expense? expense;

  const ExpenseFormView({super.key, this.expense});

  @override
  State<ExpenseFormView> createState() => _ExpenseFormViewState();
}

class _ExpenseFormViewState extends State<ExpenseFormView> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  late String _selectedCategory;
  late DateTime _selectedDate;
  bool _isSaving = false;

  bool get isEditing => widget.expense != null;

  @override
  void initState() {
    super.initState();
    final expense = widget.expense;
    _selectedCategory = expense?.category ?? DefaultCategories.names.first;
    _selectedDate = expense?.date ?? DateTime.now();
    _titleController.text = expense?.title ?? '';
    _amountController.text =
        expense != null ? expense.amount.toStringAsFixed(0) : '';
    _noteController.text = expense?.note ?? '';
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _save(FinanceProvider provider) async {
    final title = _titleController.text.trim();
    final amountText = _amountController.text.trim();
    final amount = double.tryParse(amountText);

    if (title.isEmpty) {
      _showMessage('Please enter a title');
      return;
    }

    if (amount == null || amount <= 0) {
      _showMessage('Please enter a valid amount');
      return;
    }

    setState(() {
      _isSaving = true;
    });

    if (isEditing) {
      await provider.updateExpense(
        widget.expense!.copyWith(
          title: title,
          amount: amount,
          category: _selectedCategory,
          date: _selectedDate,
          note: _noteController.text.trim(),
          clearNote: _noteController.text.trim().isEmpty,
        ),
      );
    } else {
      await provider.addExpense(
        title: title,
        amount: amount,
        category: _selectedCategory,
        date: _selectedDate,
        note: _noteController.text.trim(),
      );
    }

    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<FinanceProvider>();
    final categories = context.watch<FinanceProvider>().expenseCategories;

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
          isEditing ? 'Edit Expense' : 'Add Expense',
          style: TextStyle(
            color: AppColors.primaryText(context),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RoundTextField(
              title: 'Title',
              controller: _titleController,
            ),
            const SizedBox(height: 16),
            RoundTextField(
              title: 'Amount',
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 16),
            Text(
              'Category',
              style: TextStyle(
                color: AppColors.secondaryText(context),
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.dark
                    ? TColor.gray60.withOpacity(0.05)
                    : Colors.white,
                border: Border.all(color: TColor.gray70),
                borderRadius: BorderRadius.circular(15),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedCategory,
                  isExpanded: true,
                  dropdownColor: Theme.of(context).brightness == Brightness.dark
                      ? TColor.gray70
                      : Colors.white,
                  items: categories
                      .map(
                        (category) => DropdownMenuItem(
                          value: category,
                          child: Text(
                            category,
                            style: TextStyle(
                              color: AppColors.primaryText(context),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedCategory = value;
                      });
                    }
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Date',
              style: TextStyle(
                color: AppColors.secondaryText(context),
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 8),
            InkWell(
              onTap: _pickDate,
              borderRadius: BorderRadius.circular(15),
              child: Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? TColor.gray60.withOpacity(0.05)
                      : Colors.white,
                  border: Border.all(color: TColor.gray70),
                  borderRadius: BorderRadius.circular(15),
                ),
                alignment: Alignment.centerLeft,
                child: Text(
                  DateFormatter.display(_selectedDate),
                  style: TextStyle(color: AppColors.primaryText(context)),
                ),
              ),
            ),
            const SizedBox(height: 16),
            RoundTextField(
              title: 'Note (optional)',
              controller: _noteController,
              maxLines: 3,
            ),
            const SizedBox(height: 30),
            PrimaryButton(
              title: _isSaving
                  ? 'Saving...'
                  : isEditing
                      ? 'Update Expense'
                      : 'Save Expense',
              onPressed: _isSaving ? () {} : () => _save(provider),
            ),
          ],
        ),
      ),
    );
  }
}
