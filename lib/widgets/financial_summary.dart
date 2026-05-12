import 'package:flutter/material.dart';
import '../../../../constants/app_colors.dart';
import '../../../../constants/app_strings.dart';
import '../../../../widgets/summary_card.dart';

class FinancialSummary extends StatelessWidget {
  final String filter;

  const FinancialSummary({super.key, required this.filter});

  @override
  Widget build(BuildContext context) {
    String profit = filter == 'Daily' ? "৳ 5,200" : filter == 'Weekly' ? "৳ 35,500" : "৳ 1,45,000";
    String revenue = filter == 'Daily' ? "৳ 7,000" : filter == 'Weekly' ? "৳ 45,000" : "৳ 1,80,000";
    String expense = filter == 'Daily' ? "৳ 1,800" : filter == 'Weekly' ? "৳ 9,500" : "৳ 35,000";

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.primary, Color(0xFF5C6BC0)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 10))],
          ),
          child: Stack(
            children: [
              Positioned(
                right: -20,
                bottom: -20,
                child: Icon(Icons.account_balance_wallet_rounded, size: 120, color: Colors.white.withOpacity(0.1)),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(AppStrings.netProfit, style: TextStyle(color: Colors.white70, fontSize: 16, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(profit, style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(8)),
                        child: const Row(
                          children: [
                            Icon(Icons.trending_up, color: Colors.white, size: 14),
                            SizedBox(width: 4),
                            Text("12%", style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: SummaryCard(title: AppStrings.totalRevenue, amount: revenue, icon: Icons.arrow_upward_rounded, color: AppColors.success)),
            const SizedBox(width: 16),
            Expanded(child: SummaryCard(title: AppStrings.totalExpense, amount: expense, icon: Icons.arrow_downward_rounded, color: AppColors.danger)),
          ],
        ),
      ],
    );
  }
}