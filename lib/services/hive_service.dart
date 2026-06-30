import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const expensesBoxName = 'expenses';
  static const incomesBoxName = 'incomes';
  static const settingsBoxName = 'settings';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(settingsBoxName);
    await Hive.openBox(expensesBoxName);
    await Hive.openBox(incomesBoxName);
  }

  static Box get settingsBox => Hive.box(settingsBoxName);
  static Box get expensesBox => Hive.box(expensesBoxName);
  static Box get incomesBox => Hive.box(incomesBoxName);
}
