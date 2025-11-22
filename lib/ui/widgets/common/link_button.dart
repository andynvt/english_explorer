import 'package:flutter/material.dart';

class LinkButton extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  const LinkButton({super.key, required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Text(text, style: const TextStyle(color: Color(0xFF32F08D), fontSize: 14)),
    );
  }
}
