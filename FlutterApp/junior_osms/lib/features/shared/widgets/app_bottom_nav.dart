import 'package:flutter/material.dart';

class AppBottomNav extends StatelessWidget {
  final int index;
  final Function(int) onTap;
  final Color activeColor;

  const AppBottomNav({
    super.key,
    required this.index,
    required this.onTap,
    required this.activeColor,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: index,
      onTap: onTap,
      selectedItemColor: activeColor,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home_rounded),
          label: "Home",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.check_circle_outline),
          activeIcon: Icon(Icons.check_circle),
          label: "Attendance",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_border),
          activeIcon: Icon(Icons.favorite),
          label: "Health",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.cake_outlined),
          activeIcon: Icon(Icons.cake_rounded),
          label: "Birthday",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person_rounded),
          label: "Profile",
        ),
      ],
    );
  }
}