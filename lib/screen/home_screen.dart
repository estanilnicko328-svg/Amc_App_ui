import 'package:flutter/material.dart';
import 'feed_screen.dart';
import 'search_screen.dart';
import 'reels_screen.dart';
import 'add_post_screen.dart';
import 'profile_screen.dart';
import 'notification_screen.dart';

class HomeScreen extends StatefulWidget {
  // THIS IS THE FIX: A StatefulWidget should not have a 'const' constructor.
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  int _notificationCount = 3; // Sample notification count
  late TabController _tabController;
  // This is the correct, efficient way to initialize the screen list.
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    _screens = [
      FeedScreen(),
      const SearchScreen(),
      const ReelsScreen(),
      AddPostScreen(),
      const NotificationScreen(),
      ProfileScreen(tabController: _tabController),
    ];
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,

        // This is correct. It allows the theme from main.dart to control the colors.
        items:  [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_outlined),
            activeIcon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library_outlined),
            activeIcon: Icon(Icons.video_library),
            label: 'Reels',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box_outlined),
            activeIcon: Icon(Icons.add_box),
            label: 'Add Post',
          ),
          BottomNavigationBarItem(
            icon: _notificationCount > 0
                ? Badge(
                    label: Text('$_notificationCount', style: TextStyle(color: Colors.white, fontSize: 10)),
                    child: Icon(Icons.favorite_border),
                  )
                : Icon(Icons.favorite_border),
            activeIcon: _notificationCount > 0
                ? Badge(
                    label: Text('$_notificationCount', style: TextStyle(color: Colors.white, fontSize: 10)),
                    child: Icon(Icons.favorite),
                  )
                : Icon(Icons.favorite),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle_outlined),
            activeIcon: Icon(Icons.account_circle),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
