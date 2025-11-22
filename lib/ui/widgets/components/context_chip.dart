import 'package:flutter/material.dart';

class ContextChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const ContextChip({super.key, required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF32F08D) : Colors.white,
          borderRadius: BorderRadius.circular(32768),
          border: selected ? null : Border.all(color: const Color(0xFFE5E5E5)),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: selected ? Colors.white : const Color(0xFF525252),
          ),
        ),
      ),
    );
  }
}
