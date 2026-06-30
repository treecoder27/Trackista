import 'package:expense_tracker/common/app_theme.dart';
import 'package:expense_tracker/providers/finance_provider.dart';
import 'package:expense_tracker/services/hive_service.dart';
import 'package:expense_tracker/view/main_tab/main_tab_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveService.init();

  final financeProvider = FinanceProvider();
  await financeProvider.init();

  runApp(
    ChangeNotifierProvider.value(
      value: financeProvider,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final financeProvider = context.watch<FinanceProvider>();

    return MaterialApp(
      title: 'Trackista',
      debugShowCheckedModeBanner: false,
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      themeMode: financeProvider.themeMode,
      home: const MainTabView(),
    );
  }
}
