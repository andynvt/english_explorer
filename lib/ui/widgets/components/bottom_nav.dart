import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  final int index;
  final ValueChanged<int> onChanged;
  const BottomNav({super.key, required this.index, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    const brand = Color(0xFF32F08D);
    return NavigationBarTheme(
      data: NavigationBarThemeData(
        indicatorColor: brand.withOpacity(0.15),
        labelTextStyle: MaterialStateProperty.resolveWith(
          (states) => TextStyle(fontSize: 12, color: states.contains(MaterialState.selected) ? brand : const Color(0xFF404040)),
        ),
        iconTheme: MaterialStateProperty.resolveWith(
          (states) => IconThemeData(color: states.contains(MaterialState.selected) ? brand : const Color(0xFF404040)),
        ),
      ),
      child: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: onChanged,
        backgroundColor: Colors.white,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.camera_alt_outlined), selectedIcon: Icon(Icons.camera_alt), label: 'Camera'),
          NavigationDestination(icon: Icon(Icons.book_outlined), selectedIcon: Icon(Icons.book), label: 'Lessons'),
          NavigationDestination(icon: Icon(Icons.edit_note_outlined), selectedIcon: Icon(Icons.edit_note), label: 'Journal'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
