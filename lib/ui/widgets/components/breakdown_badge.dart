import 'package:flutter/material.dart';

class BreakdownBadge extends StatelessWidget {
  final String token;
  final String explanation;
  const BreakdownBadge({super.key, required this.token, required this.explanation});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: const Color(0xFFFAFAFA), borderRadius: BorderRadius.circular(16)),
      padding: const EdgeInsets.fromLTRB(16, 19, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(color: const Color(0xFFE8FBF3), borderRadius: BorderRadius.circular(32768), border: Border.all(color: const Color(0x4D32F08D))),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            child: Text(token, style: const TextStyle(fontSize: 12, color: Color(0xFF0D9960), fontWeight: FontWeight.w500)),
          ),
          const SizedBox(height: 8),
          Text(explanation, style: const TextStyle(fontSize: 14, color: Color(0xFF525252))),
        ],
      ),
    );
  }
}
