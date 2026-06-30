import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../data/default_categories.dart';
import '../models/expense.dart';
import '../models/income.dart';
import '../models/transaction_item.dart';
import '../services/storage_repository.dart';

class FinanceProvider extends ChangeNotifier {
  FinanceProvider({
    ExpenseRepository? expenseRepository,
    IncomeRepository? incomeRepository,
    SettingsRepository? settingsRepository,
  })  : _expenseRepository = expenseRepository ?? ExpenseRepository(),
        _incomeRepository = incomeRepository ?? IncomeRepository(),
        _settingsRepository = settingsRepository ?? SettingsRepository();

  final ExpenseRepository _expenseRepository;
  final IncomeRepository _incomeRepository;
  final SettingsRepository _settingsRepository;
  final _uuid = const Uuid();

  List<Expense> _expenses = [];
  List<Income> _incomes = [];
  ThemeMode _themeMode = ThemeMode.dark;
  bool _initialized = false;

  bool get isInitialized => _initialized;
  List<Expense> get expenses => List.unmodifiable(_expenses);
  List<Income> get incomes => List.unmodifiable(_incomes);
  ThemeMode get themeMode => _themeMode;

  double get totalIncome =>
      _incomes.fold(0, (sum, income) => sum + income.amount);

  double get totalExpense =>
      _expenses.fold(0, (sum, expense) => sum + expense.amount);

  double get balance => totalIncome - totalExpense;

  Future<void> init() async {
    _expenses = _expenseRepository.getAll();
    _incomes = _incomeRepository.getAll();
    _themeMode = _settingsRepository.getThemeMode() == 'light'
        ? ThemeMode.light
        : ThemeMode.dark;
    _initialized = true;
    notifyListeners();
  }

  List<TransactionItem> getRecentTransactions({int limit = 10}) {
    final items = <TransactionItem>[
      ..._expenses.map(
        (expense) => TransactionItem(
          id: expense.id,
          title: expense.title,
          amount: expense.amount,
          date: expense.date,
          type: TransactionType.expense,
          category: expense.category,
          note: expense.note,
        ),
      ),
      ..._incomes.map(
        (income) => TransactionItem(
          id: income.id,
          title: income.title,
          amount: income.amount,
          date: income.date,
          type: TransactionType.income,
          note: income.note,
        ),
      ),
    ]..sort((a, b) => b.date.compareTo(a.date));

    if (items.length <= limit) {
      return items;
    }
    return items.sublist(0, limit);
  }

  double getMonthlyExpense([DateTime? referenceDate]) {
    final now = referenceDate ?? DateTime.now();
    return _expenses
        .where(
          (expense) =>
              expense.date.year == now.year && expense.date.month == now.month,
        )
        .fold(0, (sum, expense) => sum + expense.amount);
  }

  Map<String, double> getMonthlyCategoryTotals([DateTime? referenceDate]) {
    final now = referenceDate ?? DateTime.now();
    final totals = <String, double>{};

    for (final expense in _expenses) {
      if (expense.date.year == now.year && expense.date.month == now.month) {
        totals[expense.category] =
            (totals[expense.category] ?? 0) + expense.amount;
      }
    }

    return totals;
  }

  List<MapEntry<String, double>> getMonthlyCategoryBreakdown([
    DateTime? referenceDate,
  ]) {
    final totals = getMonthlyCategoryTotals(referenceDate);
    final entries = totals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return entries;
  }

  Expense? getExpenseById(String id) => _expenseRepository.getById(id);
  Income? getIncomeById(String id) => _incomeRepository.getById(id);

  Future<void> addExpense({
    required String title,
    required double amount,
    required String category,
    required DateTime date,
    String? note,
  }) async {
    final expense = Expense(
      id: _uuid.v4(),
      title: title.trim(),
      amount: amount,
      category: category,
      date: date,
      note: note?.trim().isEmpty ?? true ? null : note?.trim(),
    );

    await _expenseRepository.save(expense);
    _expenses = _expenseRepository.getAll();
    notifyListeners();
  }

  Future<void> updateExpense(Expense expense) async {
    await _expenseRepository.save(expense);
    _expenses = _expenseRepository.getAll();
    notifyListeners();
  }

  Future<void> deleteExpense(String id) async {
    await _expenseRepository.delete(id);
    _expenses = _expenseRepository.getAll();
    notifyListeners();
  }

  Future<void> addIncome({
    required String title,
    required double amount,
    required DateTime date,
    String? note,
  }) async {
    final income = Income(
      id: _uuid.v4(),
      title: title.trim(),
      amount: amount,
      date: date,
      note: note?.trim().isEmpty ?? true ? null : note?.trim(),
    );

    await _incomeRepository.save(income);
    _incomes = _incomeRepository.getAll();
    notifyListeners();
  }

  Future<void> updateIncome(Income income) async {
    await _incomeRepository.save(income);
    _incomes = _incomeRepository.getAll();
    notifyListeners();
  }

  Future<void> deleteIncome(String id) async {
    await _incomeRepository.delete(id);
    _incomes = _incomeRepository.getAll();
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await _settingsRepository.setThemeMode(
      mode == ThemeMode.light ? 'light' : 'dark',
    );
    notifyListeners();
  }

  List<String> get expenseCategories => DefaultCategories.names;
}
