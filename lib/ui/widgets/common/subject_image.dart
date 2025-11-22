import 'package:flutter/material.dart';

class SubjectImage extends StatelessWidget {
  final String title;
  const SubjectImage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final icon = _iconFor(title);
    final colors = _gradientFor(title);
    return Container(
      height: 144,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: colors, begin: Alignment.topCenter, end: Alignment.bottomCenter),
      ),
      child: Center(
        child: Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(color: const Color(0x33FFFFFF), shape: BoxShape.circle),
          child: Icon(icon, size: 40, color: Colors.black87),
        ),
      ),
    );
  }

  IconData _iconFor(String t) {
    final s = t.toLowerCase();
    if (s.contains('coffee') || s.contains('espresso')) return Icons.local_cafe;
    if (s.contains('croissant') || s.contains('bread') || s.contains('bakery')) return Icons.breakfast_dining;
    if (s.contains('machine') || s.contains('maker')) return Icons.coffee_maker;
    return Icons.category_outlined;
  }

  List<Color> _gradientFor(String t) {
    final s = t.toLowerCase();
    if (s.contains('coffee')) return const [Color(0xFFFDE68A), Color(0xFFF59E0B)];
    if (s.contains('croissant')) return const [Color(0xFFFFE4E6), Color(0xFFF43F5E)];
    if (s.contains('espresso')) return const [Color(0xFFDDD6FE), Color(0xFF7C3AED)];
    if (s.contains('machine')) return const [Color(0xFFBAE6FD), Color(0xFF0EA5E9)];
    return const [Color(0xFFEFEFF1), Color(0xFFD4D4D8)];
  }
}
