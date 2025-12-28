import 'package:flutter/material.dart';
import '../widgets/glassmorphic_navbar.dart';
import 'dashboard/dashboard_screen.dart';
import 'market/market_screen.dart';
import 'portfolio/portfolio_screen.dart';
import 'orders/order_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    DashboardScreen(),
    MarketScreen(),
    PortfolioScreen(),
    OrderScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topCenter,
            radius: 1.2,
            colors: [Color(0xFF1DE782), Color(0xFF10191A)],
          ),
        ),
        child: Center(child: _screens[_selectedIndex]),
      ),
      bottomNavigationBar: GlassmorphicNavBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
