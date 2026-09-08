import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../create_report/create_report_screen.dart';
import '../home/home_screen.dart';
import '../map/civic_map_screen.dart';
import '../profile/profile_screen.dart';
import '../reports/my_reports_screen.dart';

/// Application Main Shell with Bottom Navigation Bar and Prominent Report FAB.
class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _currentIndex = 0;

  void _onTabSelected(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final pages = [
      HomeScreen(onNavigateToTab: _onTabSelected),
      const MyReportsScreen(),
      const CivicMapScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'fab_report_issue',
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        icon: const Icon(Icons.add_a_photo_rounded, size: 20),
        label: const Text(
          'Report Issue',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 14,
            letterSpacing: 0.2,
          ),
        ),
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const CreateReportScreen(),
            ),
          );
        },
      ),
      floatingActionButtonLocation: const _RaisedCenterFloatingActionButtonLocation(gap: 16.0),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _onTabSelected,
          type: BottomNavigationBarType.fixed,
          backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
          selectedItemColor: AppColors.primaryLight,
          unselectedItemColor: isDark ? AppColors.darkTextMuted : AppColors.lightTextMuted,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.assignment_outlined),
              activeIcon: Icon(Icons.assignment_rounded),
              label: 'Reports',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.map_outlined),
              activeIcon: Icon(Icons.map_rounded),
              label: 'Map',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_rounded),
              activeIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}

/// Custom FAB location that positions the button cleanly above the footer panel
/// so all navigation options (including Reports and Map) remain unobstructed.
class _RaisedCenterFloatingActionButtonLocation extends FloatingActionButtonLocation {
  final double gap;
  const _RaisedCenterFloatingActionButtonLocation({this.gap = 16.0});

  @override
  Offset getOffset(ScaffoldPrelayoutGeometry scaffoldGeometry) {
    final double fabX = (scaffoldGeometry.scaffoldSize.width - scaffoldGeometry.floatingActionButtonSize.width) / 2.0;
    final double fabHeight = scaffoldGeometry.floatingActionButtonSize.height;
    // contentBottom represents the top edge of the bottom navigation bar
    final double fabY = scaffoldGeometry.contentBottom - fabHeight - gap;
    return Offset(fabX, fabY);
  }
}
