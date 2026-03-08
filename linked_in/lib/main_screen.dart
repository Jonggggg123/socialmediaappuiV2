import 'package:flutter/material.dart';
import 'screens/feed_screen.dart';
import 'screens/profile_screen.dart';

// MainScreen is a StatefulWidget that serves as the root container for the main app UI.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // _selectedIndex tracks the currently active tab in the BottomNavigationBar.
  int _selectedIndex = 0;

  // _screens holds the list of widgets to display based on the selected tab index.
  final List<Widget> _screens = [
    const FeedScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The body updates dynamically based on the _selectedIndex.
      body: _screens[_selectedIndex],
      // BottomNavigationBar allows users to switch between different screens.
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        // onTap updates the state to the new index when a tab is clicked.
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        // Navigation items for Home (Feed) and Profile.
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
