import 'package:flutter/material.dart';
import 'package:islamic_app/features/Quran/views/surah_list.dart';
import 'package:islamic_app/features/home/views/home.dart';
import 'package:islamic_app/features/notifications/views/notifications.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

class AppLayout extends StatefulWidget {
  const AppLayout({super.key});
  static late PersistentTabController controller;

  @override
  State<AppLayout> createState() => _AppLayoutState();
}

class _AppLayoutState extends State<AppLayout> {
  @override
  void initState() {
    super.initState();
    AppLayout.controller = PersistentTabController(initialIndex: 0);
  }

  List<Widget> _buildScreens() {
    return [Home(), SurahListScreen(), Notifications()];
  }

  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      context,
      controller: AppLayout.controller,
      screens: _buildScreens(),
      padding: const EdgeInsets.all(8),
      backgroundColor: const Color(0xFF3D3522), 
      decoration: const NavBarDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
        colorBehindNavBar: Color(0xFFFBF6EC), 
      ),
      navBarStyle: NavBarStyle.style6,
      items: [
        _navBarItem(Icons.home_outlined, 'Home'),
        _navBarItem(Icons.menu_book_sharp, 'Quran'),
        _navBarItem(Icons.notifications_outlined, 'Notifications'),
      ],
    );
  }

  PersistentBottomNavBarItem _navBarItem(IconData icon, String title) {
    return PersistentBottomNavBarItem(
      icon: Icon(icon),
      title: title,
      textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
      activeColorPrimary: const Color(0xFF3D3522), 
      activeColorSecondary: Colors.white, 
      inactiveColorPrimary: const Color(0xFF9A8C6A), 
      inactiveColorSecondary: const Color(0xFF9A8C6A),
    );
  }
}
