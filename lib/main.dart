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

  // Screens: 0=Dashboard, 1=Brokerage, 2=Quotes, 3=Sales, 4=Purchases,
  //          5=Booking, 6=Freight, 7=Container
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

  final List<_NavItem> _secondaryNav = const [
    _NavItem(label: 'Sales', icon: Icons.trending_up_outlined, activeIcon: Icons.trending_up),
    _NavItem(label: 'Purchases', icon: Icons.shopping_cart_outlined, activeIcon: Icons.shopping_cart),
    _NavItem(label: 'Booking', icon: Icons.directions_boat_outlined, activeIcon: Icons.directions_boat),
    _NavItem(label: 'Freight', icon: Icons.local_shipping_outlined, activeIcon: Icons.local_shipping),
    _NavItem(label: 'Container', icon: Icons.inventory_2_outlined, activeIcon: Icons.inventory_2),
  ];

  bool get _isSecondarySelected => _selectedIndex >= 3;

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
      currentIndex: _isSecondarySelected ? 3 : _selectedIndex,
      onTap: (i) {
        if (i == 0) {
          setState(() => _selectedIndex = 0);
        } else if (i == 1) {
          setState(() => _selectedIndex = 1);
        } else if (i == 2) {
          setState(() => _selectedIndex = 2);
        } else if (i == 3) {
          // More — if already in secondary, keep current; else set to 3
          if (!_isSecondarySelected) {
            setState(() => _selectedIndex = 3);
          }
        }
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard_outlined),
          activeIcon: Icon(Icons.dashboard),
          label: 'Dashboard',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.swap_horiz_outlined),
          activeIcon: Icon(Icons.swap_horiz),
          label: 'Brokerage',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.request_quote_outlined),
          activeIcon: Icon(Icons.request_quote),
          label: 'Quotes',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.more_horiz_outlined),
          activeIcon: Icon(Icons.more_horiz),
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
          final actualIndex = i + 3;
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
