import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../common/app_theme.dart';
import '../../common/color_extension.dart';
import '../home/home_view.dart';
import '../settings/settings_view.dart';
import '../spending_budgets/spending_budgets_view.dart';
import '../transaction/add_transaction_sheet.dart';

class MainTabView extends StatefulWidget {
  const MainTabView({super.key});

  @override
  State<MainTabView> createState() => _MainTabViewState();
}

class _MainTabViewState extends State<MainTabView> {
  int selectedTab = 0;

  final List<Widget> pages = const [
    HomeView(),
    SpendingBudgetsView(),
    SettingsView(showBackButton: false),
  ];

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.leanBack);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: AppColors.background(context),
      body: IndexedStack(
        index: selectedTab,
        children: pages,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: TColor.secondary,
        onPressed: () => AddTransactionSheet.show(context),
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        color: isDark ? Colors.black : Colors.white,
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: SizedBox(
          height: 65,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    selectedTab = 0;
                  });
                },
                icon: Icon(
                  Icons.home_rounded,
                  color: selectedTab == 0
                      ? (isDark ? TColor.white : TColor.gray)
                      : AppColors.secondaryText(context),
                ),
              ),
              IconButton(
                onPressed: () {
                  setState(() {
                    selectedTab = 1;
                  });
                },
                icon: Icon(
                  Icons.account_balance_wallet_rounded,
                  color: selectedTab == 1
                      ? (isDark ? TColor.white : TColor.gray)
                      : AppColors.secondaryText(context),
                ),
              ),
              const SizedBox(width: 40),
              IconButton(
                onPressed: () {
                  setState(() {
                    selectedTab = 2;
                  });
                },
                icon: Icon(
                  Icons.settings_rounded,
                  color: selectedTab == 2
                      ? (isDark ? TColor.white : TColor.gray)
                      : AppColors.secondaryText(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
