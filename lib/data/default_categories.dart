import 'package:flutter/material.dart';

import '../common/color_extension.dart';
import '../models/transaction_item.dart';

class DefaultCategories {
  static const List<String> names = [
    'Food',
    'Transport',
    'Shopping',
    'Bills',
    'Entertainment',
    'Health',
    'Education',
    'Salary',
    'Other',
  ];

  static CategoryInfo infoFor(String name) {
    switch (name) {
      case 'Food':
        return CategoryInfo(
          name: name,
          icon: Icons.restaurant,
          color: TColor.secondary,
        );
      case 'Transport':
        return CategoryInfo(
          name: name,
          icon: Icons.directions_bus,
          color: Colors.orange,
        );
      case 'Shopping':
        return CategoryInfo(
          name: name,
          icon: Icons.shopping_bag,
          color: Colors.purple,
        );
      case 'Bills':
        return CategoryInfo(
          name: name,
          icon: Icons.receipt_long,
          color: Colors.blue,
        );
      case 'Entertainment':
        return CategoryInfo(
          name: name,
          icon: Icons.movie,
          color: Colors.green,
        );
      case 'Health':
        return CategoryInfo(
          name: name,
          icon: Icons.health_and_safety,
          color: Colors.teal,
        );
      case 'Education':
        return CategoryInfo(
          name: name,
          icon: Icons.school,
          color: Colors.indigo,
        );
      case 'Salary':
        return CategoryInfo(
          name: name,
          icon: Icons.payments,
          color: Colors.lightGreen,
        );
      default:
        return CategoryInfo(
          name: name,
          icon: Icons.category,
          color: TColor.gray40,
        );
    }
  }
}
