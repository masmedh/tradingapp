import 'package:flutter/material.dart';
import 'glassmorphic_container.dart';

class GlassmorphicDrawer extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemTap;

  const GlassmorphicDrawer({
    Key? key,
    required this.selectedIndex,
    required this.onItemTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final items = [
      _DrawerItem(icon: Icons.dashboard, label: 'Dashboard'),
      _DrawerItem(icon: Icons.show_chart, label: 'Market'),
      _DrawerItem(icon: Icons.shopping_cart, label: 'Orders'),
      _DrawerItem(icon: Icons.pie_chart, label: 'Portfolio'),
      _DrawerItem(icon: Icons.settings, label: 'Settings'),
    ];
    return Drawer(
      backgroundColor: Colors.transparent,
      child: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topLeft,
            radius: 1.2,
            colors: [Color(0xFF1DE782), Color(0xFF10191A)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 32),
              // Profile section
              GlassmorphicContainer(
                width: 120,
                height: 120,
                borderRadius: 60,
                blur: 18,
                child: Center(
                  child: CircleAvatar(
                    radius: 48,
                    backgroundColor: Colors.white24,
                    child: Icon(Icons.person, size: 48, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Welcome!',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 32),
              // Navigation items
              Expanded(
                child: ListView.separated(
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (context, idx) {
                    final isSelected = idx == selectedIndex;
                    return GestureDetector(
                      onTap: () => onItemTap(idx),
                      child: GlassmorphicContainer(
                        width: 200,
                        height: 56,
                        borderRadius: 18,
                        blur: 16,
                        borderColor: isSelected
                            ? const Color(0xFF1DE782)
                            : Colors.white24,
                        borderWidth: isSelected ? 2.5 : 1.2,
                        child: Row(
                          children: [
                            const SizedBox(width: 18),
                            Icon(
                              items[idx].icon,
                              color: isSelected
                                  ? const Color(0xFF1DE782)
                                  : Colors.white70,
                              size: 28,
                            ),
                            const SizedBox(width: 18),
                            Text(
                              items[idx].label,
                              style: TextStyle(
                                color: isSelected
                                    ? const Color(0xFF1DE782)
                                    : Colors.white70,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerItem {
  final IconData icon;
  final String label;
  const _DrawerItem({required this.icon, required this.label});
}
