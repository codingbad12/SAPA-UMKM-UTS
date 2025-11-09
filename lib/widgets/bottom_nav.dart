import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: currentIndex,
      onTap: onTap,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
        BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Marketplace'),
        BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Pelatihan'),
        BottomNavigationBarItem(icon: Icon(Icons.badge), label: 'Manajemen'),
        BottomNavigationBarItem(icon: Icon(Icons.forum), label: 'FAQ & Forum'),
        BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Layanan'),
      ],
    );
  }
}
