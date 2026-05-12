import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class SummaryCard extends StatelessWidget {
  final String title;
  final String amount;
  final IconData icon;
  final Color color;
  final bool isGradient;

  const SummaryCard({
    super.key,
    required this.title,
    required this.amount,
    required this.icon,
    required this.color,
    this.isGradient = false, // Default is false (solid color)
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        // Applies gradient if isGradient is true, else uses solid card color
        gradient: isGradient
            ? const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        )
            : null,
        color: isGradient ? null : AppColors.cardColor,

        // Modern smooth rounded corners
        borderRadius: BorderRadius.circular(24),

        // Premium soft shadow for floating effect
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon container with slight background tint
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isGradient ? Colors.white.withOpacity(0.2) : color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              color: isGradient ? Colors.white : color,
              size: 26,
            ),
          ),
          const SizedBox(height: 16),

          // Title text
          Text(
            title,
            style: TextStyle(
              color: isGradient ? Colors.white70 : AppColors.textSecondary,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 6),

          // Amount text
          Text(
            amount,
            style: TextStyle(
              color: isGradient ? Colors.white : AppColors.textPrimary,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}