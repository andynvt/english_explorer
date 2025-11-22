import 'package:flutter/material.dart';

class SectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  const SectionHeader({super.key, required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(color: const Color(0xFFCBFBF1), borderRadius: BorderRadius.circular(16)),
          child: Icon(icon, size: 20),
        ),
        const SizedBox(width: 8),
        Text(title, style: const TextStyle(fontSize: 20, color: Color(0xFF262626))),
      ],
    );
  }
}
