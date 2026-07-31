import 'package:flutter/material.dart';
import 'package:up2245302/app.dart';
import 'package:up2245302/controllers/app_controller.dart';
import 'package:up2245302/screens/browse_staff_screen.dart';
import 'package:up2245302/screens/favourites_screen.dart';
import 'package:up2245302/screens/manage_profile_screen.dart';
import 'package:up2245302/screens/student_dashboard_screen.dart';
import 'package:up2245302/widgets/booking_hours_notice.dart';
import 'package:up2245302/widgets/empty_state.dart';

// Main app page.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final titles = [
      'Browse supervisors',
      'Favourites',
      'Student dashboard',
      'Manage profile',
    ];

    final pages = <Widget>[
      const BrowseStaffScreen(),
      const FavouritesScreen(),
      const StudentDashboardScreen(),
      controller.mode == UserMode.staff
          ? const ManageProfileScreen()
          : EmptyState(
              icon: Icons.admin_panel_settings_outlined,
              title: 'Staff access required',
              message:
                  'Switch to Staff mode to manage areas of interest and project ideas.',
              action: FilledButton.icon(
                onPressed: () => controller.setMode(UserMode.staff),
                icon: const Icon(Icons.swap_horiz),
                label: const Text('Switch to Staff mode'),
              ),
            ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_selectedIndex]),
        actions: [
          PopupMenuButton<UserMode>(
            tooltip: 'Change user mode',
            initialValue: controller.mode,
            onSelected: controller.setMode,
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: UserMode.student,
                child: ListTile(
                  leading: Icon(Icons.school_outlined),
                  title: Text('Student mode'),
                  subtitle: Text('Browse and shortlist supervisors'),
                ),
              ),
              PopupMenuItem(
                value: UserMode.staff,
                child: ListTile(
                  leading: Icon(Icons.badge_outlined),
                  title: Text('Staff mode'),
                  subtitle: Text('Manage profile content'),
                ),
              ),
            ],
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Chip(
                avatar: Icon(
                  controller.mode == UserMode.student
                      ? Icons.school_outlined
                      : Icons.badge_outlined,
                  size: 18,
                ),
                label: Text(
                  controller.mode == UserMode.student ? 'Student' : 'Staff',
                ),
              ),
            ),
          ),
        ],
      ),
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const BookingHoursNotice(),
          NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) =>
                setState(() => _selectedIndex = index),
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.people_outline),
                selectedIcon: Icon(Icons.people),
                label: 'Browse',
              ),
              NavigationDestination(
                icon: Icon(Icons.favorite_border),
                selectedIcon: Icon(Icons.favorite),
                label: 'Favourites',
              ),
              NavigationDestination(
                icon: Icon(Icons.dashboard_outlined),
                selectedIcon: Icon(Icons.dashboard),
                label: 'Dashboard',
              ),
              NavigationDestination(
                icon: Icon(Icons.edit_note_outlined),
                selectedIcon: Icon(Icons.edit_note),
                label: 'Manage',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
