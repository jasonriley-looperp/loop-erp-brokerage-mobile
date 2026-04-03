import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'theme/app_theme.dart';
import 'screens/dashboard/dashboard_screen.dart';
import 'screens/brokerage/brokerage_list_screen.dart';
import 'screens/quotes/quotes_screen.dart';
import 'screens/sales/sales_screen.dart';
import 'screens/purchases/purchases_screen.dart';
import 'screens/booking/booking_screen.dart';
import 'screens/freight/freight_screen.dart';
import 'screens/container/container_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    const ProviderScope(
      child: LoopBrokerageApp(),
    ),
  );
}

class LoopBrokerageApp extends StatelessWidget {
  const LoopBrokerageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Loop ERP Brokerage',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  final List<_NavItem> _primaryNav = const [
    _NavItem(label: 'Dashboard', icon: Icons.dashboard_outlined, activeIcon: Icons.dashboard),
    _NavItem(label: 'Brokerage', icon: Icons.swap_horiz_outlined, activeIcon: Icons.swap_horiz),
    _NavItem(label: 'Quotes', icon: Icons.request_quote_outlined, activeIcon: Icons.request_quote),
    _NavItem(label: 'Sales', icon: Icons.trending_up_outlined, activeIcon: Icons.trending_up),
    _NavItem(label: 'Purchases', icon: Icons.shopping_cart_outlined, activeIcon: Icons.shopping_cart),
  ];

  final List<_NavItem> _secondaryNav = const [
    _NavItem(label: 'Booking', icon: Icons.directions_boat_outlined, activeIcon: Icons.directions_boat),
    _NavItem(label: 'Freight', icon: Icons.local_shipping_outlined, activeIcon: Icons.local_shipping),
    _NavItem(label: 'Container', icon: Icons.inventory_2_outlined, activeIcon: Icons.inventory_2),
  ];

  final List<Widget> _screens = const [
    DashboardScreen(),
    BrokerageListScreen(),
    QuotesScreen(),
    SalesScreen(),
    PurchasesScreen(),
    BookingScreen(),
    FreightScreen(),
    ContainerScreen(),
  ];

  bool get _isSecondarySelected => _selectedIndex >= 5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_isSecondarySelected) _buildSecondaryNav(),
          _buildPrimaryNav(),
        ],
      ),
    );
  }

  Widget _buildPrimaryNav() {
    return BottomNavigationBar(
      currentIndex: _isSecondarySelected ? 0 : _selectedIndex,
      onTap: (i) {
        if (i == 4) {
          setState(() => _selectedIndex = 5);
          return;
        }
        setState(() => _selectedIndex = i);
      },
      items: [
        ..._primaryNav.take(4).map((n) => BottomNavigationBarItem(
              icon: Icon(n.icon),
              activeIcon: Icon(n.activeIcon),
              label: n.label,
            )),
        BottomNavigationBarItem(
          icon: Icon(_isSecondarySelected ? Icons.more_horiz : Icons.more_horiz_outlined),
          label: 'More',
        ),
      ],
    );
  }

  Widget _buildSecondaryNav() {
    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppTheme.divider)),
        color: Colors.white,
      ),
      child: Row(
        children: List.generate(_secondaryNav.length, (i) {
          final item = _secondaryNav[i];
          final actualIndex = i + 5;
          final isSelected = _selectedIndex == actualIndex;
          return Expanded(
            child: InkWell(
              onTap: () => setState(() => _selectedIndex = actualIndex),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isSelected ? item.activeIcon : item.icon,
                      size: 22,
                      color: isSelected ? AppTheme.primary : AppTheme.textSecondary,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.label,
                      style: TextStyle(
                        fontSize: 11,
                        color: isSelected ? AppTheme.primary : AppTheme.textSecondary,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _NavItem {
  final String label;
  final IconData icon;
  final IconData activeIcon;
  const _NavItem({required this.label, required this.icon, required this.activeIcon});
}
