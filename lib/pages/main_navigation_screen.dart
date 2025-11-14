import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:a/globals/service_provider.dart';
import 'package:a/globals/auth_provider.dart';
import 'package:provider/provider.dart';
import 'package:a/pages/services_discovery_screen.dart';
import 'package:a/pages/bookings_screen.dart';
import 'package:a/pages/my_services_screen.dart';
import 'package:a/pages/profile_screen.dart';

@NowaGenerated()
class MainNavigationScreen extends StatefulWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() {
    return _MainNavigationScreenState();
  }
}

@NowaGenerated()
class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadInitialData();
    });
  }

  Future<void> _loadInitialData() async {
    final serviceProvider = ServiceProvider.of(context);
    await serviceProvider.fetchServices();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final isProvider = authProvider.isProvider;
    final List<Widget> screens = [
      const ServicesDiscoveryScreen(),
      const BookingsScreen(),
      if (isProvider) const MyServicesScreen(),
      const ProfileScreen(),
    ];
    return Scaffold(
      body: screens[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
        },
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore_rounded),
            label: 'استكشاف',
          ),
          const NavigationDestination(
            icon: Icon(Icons.calendar_today_outlined),
            selectedIcon: Icon(Icons.calendar_today_rounded),
            label: 'الحجوزات',
          ),
          if (isProvider)
            const NavigationDestination(
              icon: Icon(Icons.work_outline_rounded),
              selectedIcon: Icon(Icons.work_rounded),
              label: 'خدماتي',
            ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'الملف الشخصي',
          ),
        ],
      ),
    );
  }
}
