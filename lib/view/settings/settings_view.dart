import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../common/app_theme.dart';
import '../../common/color_extension.dart';
import '../../common_widget/icon_item_row.dart';
import '../../providers/finance_provider.dart';

class SettingsView extends StatefulWidget {
  final bool showBackButton;

  const SettingsView({
    super.key,
    this.showBackButton = true,
  });

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  bool notificationsEnabled = true;

  Future<void> _showThemePicker(FinanceProvider provider) async {
    final selected = await showModalBottomSheet<ThemeMode>(
      context: context,
      backgroundColor: AppColors.cardBackground(context),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Choose Theme',
                style: TextStyle(
                  color: AppColors.primaryText(context),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.dark_mode_outlined),
                title: const Text('Dark Mode'),
                trailing: provider.themeMode == ThemeMode.dark
                    ? Icon(Icons.check, color: TColor.secondary)
                    : null,
                onTap: () => Navigator.pop(context, ThemeMode.dark),
              ),
              ListTile(
                leading: const Icon(Icons.light_mode_outlined),
                title: const Text('Light Mode'),
                trailing: provider.themeMode == ThemeMode.light
                    ? Icon(Icons.check, color: TColor.secondary)
                    : null,
                onTap: () => Navigator.pop(context, ThemeMode.light),
              ),
            ],
          ),
        );
      },
    );

    if (selected != null) {
      await provider.setThemeMode(selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final finance = context.watch<FinanceProvider>();
    final themeLabel =
        finance.themeMode == ThemeMode.light ? 'Light' : 'Dark';

    return Scaffold(
      backgroundColor: AppColors.background(context),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 15,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    if (widget.showBackButton)
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: AppColors.primaryText(context),
                        ),
                      )
                    else
                      const SizedBox(width: 48),
                    Expanded(
                      child: Center(
                        child: Text(
                          'Settings',
                          style: TextStyle(
                            color: AppColors.primaryText(context),
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
                const SizedBox(height: 20),
                CircleAvatar(
                  radius: 45,
                  backgroundColor: TColor.secondary,
                  child: const Icon(
                    Icons.person,
                    size: 45,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Guest User',
                  style: TextStyle(
                    color: AppColors.primaryText(context),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Offline Mode',
                  style: TextStyle(
                    color: AppColors.secondaryText(context),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 30),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground(context),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: [
                      IconItemRow(
                        title: 'Currency',
                        icon: 'assets/img/money.png',
                        value: 'INR (₹)',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground(context),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: [
                      IconItemSwitchRow(
                        title: 'Notifications',
                        icon: 'assets/img/notification.png',
                        value: notificationsEnabled,
                        didChange: (value) {
                          setState(() {
                            notificationsEnabled = value;
                          });
                        },
                      ),
                      IconItemRow(
                        title: 'Theme',
                        icon: 'assets/img/light_theme.png',
                        value: themeLabel,
                        onTap: () => _showThemePicker(finance),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground(context),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: [
                      IconItemRow(
                        title: 'About App',
                        icon: 'assets/img/app_icon.png',
                        value: 'v1.0',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
