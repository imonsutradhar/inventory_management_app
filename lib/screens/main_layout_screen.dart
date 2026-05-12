import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'dashboard_screen.dart';

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  // Keeps track of the currently selected tab index
  int _currentIndex = 0;

  // List of screens for each tab
  final List<Widget> _screens = [
    const DashboardScreen(), // Index 0: Our actual Dashboard
    const Center(child: Text("Products Screen (Coming Soon)", style: TextStyle(fontSize: 18))), // Index 1
    const Center(child: Text("Reports Screen (Coming Soon)", style: TextStyle(fontSize: 18))), // Index 2
    const Center(child: Text("Profile Screen (Coming Soon)", style: TextStyle(fontSize: 18))), // Index 3
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Displays the screen based on the selected index
      body: _screens[_currentIndex],

      // Modern Bottom Navigation Bar
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index; // Updates the UI when a tab is tapped
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.cardColor,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.textSecondary,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.dashboard_rounded), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.inventory_2_rounded), label: "Products"),
            BottomNavigationBarItem(icon: Icon(Icons.bar_chart_rounded), label: "Reports"),
            BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: "Profile"),
          ],
        ),
      ),
    );
  }
}