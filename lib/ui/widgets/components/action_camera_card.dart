import 'package:flutter/material.dart';

class ActionCameraCard extends StatelessWidget {
  final VoidCallback? onPressed;
  const ActionCameraCard({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(24, 32, 24, 0),
      padding: const EdgeInsets.all(24),
      height: 168,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(color: Color(0x1A000000), blurRadius: 15, offset: Offset(0, 10)),
          BoxShadow(color: Color(0x1A000000), blurRadius: 6, offset: Offset(0, 4)),
        ],
        gradient: const LinearGradient(
          colors: [Color(0xFF32F08D), Color(0xFF1BC978)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                SizedBox(height: 4),
                Text('Discover Objects\nAround You', style: TextStyle(fontSize: 20, color: Color(0xFF171717))),
                SizedBox(height: 8),
                Text('Use your camera to learn new words', style: TextStyle(fontSize: 14, color: Color(0xFF262626))),
              ],
            ),
          ),
          Container(
            height: 64,
            padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
            decoration: BoxDecoration(color: const Color(0x33FFFFFF), borderRadius: BorderRadius.circular(32768)),
            child: IconButton(icon: const Icon(Icons.camera_alt_outlined, size: 32), onPressed: onPressed),
          ),
        ],
      ),
    );
  }
}
