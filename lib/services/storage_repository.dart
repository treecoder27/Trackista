import '../models/expense.dart';
import '../models/income.dart';
import 'hive_service.dart';

class ExpenseRepository {
  List<Expense> getAll() {
    return HiveService.expensesBox.values
        .map((value) => Expense.fromMap(Map<dynamic, dynamic>.from(value as Map)))
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  Future<void> save(Expense expense) async {
    await HiveService.expensesBox.put(expense.id, expense.toMap());
  }

  Future<void> delete(String id) async {
    await HiveService.expensesBox.delete(id);
  }

  Expense? getById(String id) {
    final value = HiveService.expensesBox.get(id);
    if (value == null) {
      return null;
    }
    return Expense.fromMap(Map<dynamic, dynamic>.from(value as Map));
  }
}

class IncomeRepository {
  List<Income> getAll() {
    return HiveService.incomesBox.values
        .map((value) => Income.fromMap(Map<dynamic, dynamic>.from(value as Map)))
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  Future<void> save(Income income) async {
    await HiveService.incomesBox.put(income.id, income.toMap());
  }

  Future<void> delete(String id) async {
    await HiveService.incomesBox.delete(id);
  }

  Income? getById(String id) {
    final value = HiveService.incomesBox.get(id);
    if (value == null) {
      return null;
    }
    return Income.fromMap(Map<dynamic, dynamic>.from(value as Map));
  }
}

class SettingsRepository {
  static const themeKey = 'theme_mode';

  String getThemeMode() {
    return HiveService.settingsBox.get(themeKey, defaultValue: 'dark') as String;
  }

  Future<void> setThemeMode(String mode) async {
    await HiveService.settingsBox.put(themeKey, mode);
  }
}
