import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glowscan_app/core/theme/app_theme.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:glowscan_app/features/settings/screens/settings_screen.dart';
//import 'package:glowscan_app/features/products/screens/product_list_screen.dart';
import 'package:glowscan_app/features/routine/screens/routine_screen.dart';
import 'package:glowscan_app/features/progress/screens/progress_tracker_screen.dart';
import 'package:glowscan_app/features/dashboard/screens/dashboard_screen.dart';
import 'package:glowscan_app/features/scan/screens/image_capture_screen.dart';

final mainScreenIndexProvider = StateProvider<int>((ref) => 0);

class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  static const List<Widget> _widgetOptions = <Widget>[
    DashboardScreen(),
    Text('Scan Placeholder'),
    RoutineScreen(),
    ProgressTrackerScreen(),
    SettingsScreen(),
  ];

  void _onItemTapped(int index) {
    if (index == 1) {
      // The "Scan" button index
      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => const ImageCaptureScreen()),
      );
    } else {
      ref.read(mainScreenIndexProvider.notifier).state = index;
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedIndex = ref.watch(mainScreenIndexProvider);
    return Scaffold(
      body: _widgetOptions.elementAt(selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          _buildNavItem('Home', 'assets/images/house.svg', 0, selectedIndex),
          _buildNavItem('Scan', 'assets/images/camera.svg', 1, selectedIndex),
          _buildNavItem(
              'Routine', 'assets/images/list-bullets.svg', 2, selectedIndex),
          _buildNavItem(
              'Progress', 'assets/images/chart-line.svg', 3, selectedIndex),
          _buildNavItem('Settings', 'assets/images/gear.svg', 4, selectedIndex),
        ],
        currentIndex: selectedIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: AppTheme.textPrimary,
        unselectedItemColor: AppTheme.textSecondary,
        showUnselectedLabels: true,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        onTap: _onItemTapped,
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(
      String label, String iconPath, int index, int selectedIndex) {
    return BottomNavigationBarItem(
      icon: Padding(
        padding: const EdgeInsets.only(bottom: 4.0),
        child: SvgPicture.asset(
          iconPath,
          colorFilter: ColorFilter.mode(
            selectedIndex == index
                ? AppTheme.textPrimary
                : AppTheme.textSecondary,
            BlendMode.srcIn,
          ),
        ),
      ),
      label: label,
    );
  }
}
