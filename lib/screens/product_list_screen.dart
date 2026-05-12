import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../widgets/product_list_tile.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                AppStrings.productInventory,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 20),

              // Search Bar
              _buildSearchBar(),
              const SizedBox(height: 24),

              // Scrollable List
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  children: const [
                    ProductListTile(name: "Gaming Mouse", category: "Electronics", price: "৳ 1,500", stock: 15, imageUrl: ""),
                    ProductListTile(name: "Mechanical Keyboard", category: "Electronics", price: "৳ 3,200", stock: 0, imageUrl: ""),
                    ProductListTile(name: "Office Chair", category: "Furniture", price: "৳ 8,500", stock: 5, imageUrl: ""),
                    ProductListTile(name: "LED Monitor", category: "Electronics", price: "৳ 12,000", stock: 8, imageUrl: ""),
                    ProductListTile(name: "USB-C Hub", category: "Accessories", price: "৳ 1,800", stock: 25, imageUrl: ""),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
      ),
      child: const TextField(
        decoration: InputDecoration(
          icon: Icon(Icons.search, color: AppColors.textSecondary),
          hintText: AppStrings.searchProduct,
          hintStyle: TextStyle(color: AppColors.textSecondary, fontSize: 14),
          border: InputBorder.none,
        ),
      ),
    );
  }
}