import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../common/app_theme.dart';
import '../../common/color_extension.dart';
import '../../common_widget/custom_arc_180_painter.dart';
import '../../data/default_categories.dart';
import '../../providers/finance_provider.dart';
import '../../utils/formatters.dart';

class SpendingBudgetsView extends StatelessWidget {
  const SpendingBudgetsView({super.key});

  @override
  Widget build(BuildContext context) {
    final finance = context.watch<FinanceProvider>();
    final media = MediaQuery.sizeOf(context);
    final monthlyExpense = finance.getMonthlyExpense();
    final monthlyIncome = finance.incomes
        .where(
          (income) =>
              income.date.year == DateTime.now().year &&
              income.date.month == DateTime.now().month,
        )
        .fold<double>(0, (sum, income) => sum + income.amount);
    final budgetReference = monthlyIncome > 0 ? monthlyIncome : monthlyExpense;
    final budgetProgress = budgetReference == 0
        ? 0.0
        : (monthlyExpense / budgetReference).clamp(0.0, 1.0);
    final arcProgress = (budgetProgress * 180).clamp(0.0, 180.0);
    final categoryBreakdown = finance.getMonthlyCategoryBreakdown();

    return Scaffold(
      backgroundColor: AppColors.background(context),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 20,
            ),
            child: Column(
              children: [
                Text(
                  'Budget Overview',
                  style: TextStyle(
                    color: AppColors.primaryText(context),
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: media.width * 0.65,
                      height: media.width * 0.35,
                      child: CustomPaint(
                        painter: CustomArc180Painter(
                          drwArcs: [
                            ArcValueModel(
                              color: TColor.secondary,
                              value: arcProgress,
                            ),
                          ],
                          end: arcProgress,
                          width: 14,
                          bgWidth: 8,
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        Text(
                          CurrencyFormatter.format(monthlyExpense),
                          style: TextStyle(
                            color: AppColors.primaryText(context),
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Spent This Month',
                          style: TextStyle(
                            color: AppColors.secondaryText(context),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground(context),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            'Monthly Budget',
                            style: TextStyle(
                              color: AppColors.primaryText(context),
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      LinearProgressIndicator(
                        value: budgetProgress,
                        minHeight: 12,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Used ${CurrencyFormatter.format(monthlyExpense)}',
                            style: TextStyle(
                              color: AppColors.secondaryText(context),
                            ),
                          ),
                          Text(
                            budgetReference == 0
                                ? 'No income yet'
                                : '${CurrencyFormatter.format(budgetReference)} Limit',
                            style: TextStyle(
                              color: AppColors.secondaryText(context),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                Row(
                  children: [
                    Text(
                      'Categories',
                      style: TextStyle(
                        color: AppColors.primaryText(context),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                if (categoryBreakdown.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground(context),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(
                      'No category spending yet this month.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.secondaryText(context),
                      ),
                    ),
                  )
                else
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: categoryBreakdown.length,
                    itemBuilder: (context, index) {
                      final entry = categoryBreakdown[index];
                      final categoryInfo = DefaultCategories.infoFor(entry.key);
                      final progress = monthlyExpense == 0
                          ? 0.0
                          : (entry.value / monthlyExpense).clamp(0.0, 1.0);

                      return Container(
                        margin: const EdgeInsets.only(bottom: 15),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.cardBackground(context),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 8,
                                  backgroundColor: categoryInfo.color,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    entry.key,
                                    style: TextStyle(
                                      color: AppColors.primaryText(context),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(
                                  CurrencyFormatter.format(entry.value),
                                  style: TextStyle(
                                    color: AppColors.secondaryText(context),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            LinearProgressIndicator(
                              value: progress,
                              minHeight: 8,
                              borderRadius: BorderRadius.circular(20),
                              color: categoryInfo.color,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
