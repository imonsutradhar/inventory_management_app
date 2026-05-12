import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_button.dart';

class AddProductScreen extends StatelessWidget {
  const AddProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          AppStrings.addNewProduct,
          style: TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Image Upload Section
            _buildImageUploadArea(),
            const SizedBox(height: 32),

            // 2. Form Fields using reusable widgets
            const CustomTextField(
              label: AppStrings.productName,
              hint: "e.g. Wireless Mouse",
              icon: Icons.shopping_bag_outlined,
            ),
            const SizedBox(height: 20),

            const CustomTextField(
              label: AppStrings.category,
              hint: "e.g. Electronics",
              icon: Icons.category_outlined,
            ),
            const SizedBox(height: 20),

            Row(
              children: const [
                Expanded(
                  child: CustomTextField(
                    label: AppStrings.price,
                    hint: "0.00",
                    icon: Icons.attach_money_rounded,
                    isNumber: true,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: CustomTextField(
                    label: AppStrings.quantity,
                    hint: "0",
                    icon: Icons.inventory_2_outlined,
                    isNumber: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),

            // 3. Save Button using reusable widget
            CustomButton(
              text: AppStrings.saveProduct,
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  // Page-specific widget kept inside the file
  Widget _buildImageUploadArea() {
    return Container(
      width: double.infinity,
      height: 160,
      decoration: BoxDecoration(
        color: AppColors.primaryLight.withOpacity(0.1),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.primaryLight.withOpacity(0.3), width: 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.add_a_photo_outlined, color: AppColors.primary, size: 32),
          ),
          const SizedBox(height: 12),
          const Text(
            AppStrings.uploadImage,
            style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 14),
          ),
        ],
      ),
    );
  }
}