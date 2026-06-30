import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../common/app_theme.dart';

class IconItemRow extends StatelessWidget {
  final String title;
  final String icon;
  final String value;
  final VoidCallback? onTap;

  const IconItemRow({
    super.key,
    required this.title,
    required this.icon,
    required this.value,
    this.onTap,
  });

  IconData getIcon() {
    switch (title) {
      case 'Profile':
        return Icons.person_outline;
      case 'Currency':
        return Icons.currency_rupee;
      case 'Monthly Budget':
        return Icons.account_balance_wallet_outlined;
      case 'Theme':
        return Icons.dark_mode_outlined;
      case 'Help & Support':
        return Icons.help_outline;
      case 'About App':
        return Icons.info_outline;
      default:
        return Icons.settings_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Icon(
        getIcon(),
        color: AppColors.secondaryText(context),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: AppColors.primaryText(context),
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: value.isEmpty
          ? Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.secondaryText(context),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    color: AppColors.secondaryText(context),
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: AppColors.secondaryText(context),
                ),
              ],
            ),
    );
  }
}

class IconItemSwitchRow extends StatelessWidget {
  final String title;
  final String icon;
  final bool value;
  final ValueChanged<bool> didChange;

  const IconItemSwitchRow({
    super.key,
    required this.title,
    required this.icon,
    required this.didChange,
    required this.value,
  });

  IconData getIcon() {
    return Icons.notifications_none;
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        getIcon(),
        color: AppColors.secondaryText(context),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: AppColors.primaryText(context),
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: CupertinoSwitch(
        value: value,
        onChanged: didChange,
      ),
    );
  }
}
