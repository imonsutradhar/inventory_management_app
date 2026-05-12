import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../widgets/summary_card.dart';
import '../widgets/quick_action_button.dart';
import '../widgets/activity_tile.dart';
import 'add_product_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      // SafeArea ensures content doesn't go under the notch or status bar
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Custom Top Header
              _buildHeader(),
              const SizedBox(height: 32),

              // Overview Section
              const Text(
                  AppStrings.overview,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary)
              ),
              const SizedBox(height: 16),
              _buildOverviewCards(),

              const SizedBox(height: 32),

              // Quick Actions Section
              const Text(
                  AppStrings.quickActions,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary)
              ),
              const SizedBox(height: 16),
              _buildQuickActions(context),

              const SizedBox(height: 32),

              // Recent Activity Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                      AppStrings.recentActivity,
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary)
                  ),
                  TextButton(
                      onPressed: () {},
                      child: const Text(AppStrings.seeAll, style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600))
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _buildRecentActivity(),
            ],
          ),
        ),
      ),
    );
  }

  // Header Widget built inside the same file to keep it simple for now
  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: AppColors.primaryLight.withOpacity(0.3),
              child: const Icon(Icons.person, color: AppColors.primary, size: 28),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                    AppStrings.welcomeMessage,
                    style: TextStyle(color: AppColors.textSecondary, fontSize: 14, fontWeight: FontWeight.w500)
                ),
                Text(
                    AppStrings.userName,
                    style: TextStyle(color: AppColors.textPrimary, fontSize: 22, fontWeight: FontWeight.bold)
                ),
              ],
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
              color: AppColors.cardColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))
              ]
          ),
          child: const Icon(Icons.notifications_none_rounded, color: AppColors.textPrimary, size: 26),
        ),
      ],
    );
  }

  Widget _buildOverviewCards() {
    return Row(
      children: const [
        Expanded(
            child: SummaryCard(
              title: AppStrings.totalSales,
              amount: "৳ 45,000",
              icon: Icons.trending_up_rounded,
              color: AppColors.success,
              isGradient: true,
            )
        ),
        SizedBox(width: 16),
        Expanded(
            child: SummaryCard(
              title: AppStrings.lowStock,
              amount: "12 Items",
              icon: Icons.warning_amber_rounded,
              color: AppColors.warning,
            )
        ),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        QuickActionButton(title: AppStrings.scanReceipt, icon: Icons.document_scanner_rounded, color: AppColors.primary, onTap: () {}),
        QuickActionButton(title: AppStrings.addProduct, icon: Icons.add_box_rounded, color: AppColors.success, onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddProductScreen())
          );
        }),
        QuickActionButton(title: AppStrings.addExpense, icon: Icons.money_off_rounded, color: AppColors.danger, onTap: () {}),
        QuickActionButton(title: AppStrings.viewReports, icon: Icons.bar_chart_rounded, color: AppColors.warning, onTap: () {}),
      ],
    );
  }

  Widget _buildRecentActivity() {
    return Column(
      children: const [
        ActivityTile(title: "Sold: Wireless Mouse", subtitle: "Today, 10:30 AM", trailing: "+ ৳ 1,200", color: AppColors.success, icon: Icons.shopping_bag_outlined),
        ActivityTile(title: "Expense: Electricity Bill", subtitle: "Yesterday, 04:15 PM", trailing: "- ৳ 3,500", color: AppColors.danger, icon: Icons.receipt_long_outlined),
        ActivityTile(title: "Restocked: Keyboards", subtitle: "May 10, 09:00 AM", trailing: "50 Units", color: AppColors.primary, icon: Icons.inventory_2_outlined),
      ],
    );
  }
}