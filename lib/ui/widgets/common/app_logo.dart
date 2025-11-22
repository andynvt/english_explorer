import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppLogo extends StatelessWidget {
  final Color primaryTextColor;
  final Color secondaryTextColor;
  final Color iconColor;
  final double boxSize;
  final Color boxBackgroundColor;
  const AppLogo({
    super.key,
    this.primaryTextColor = const Color(0xFF171717),
    this.secondaryTextColor = const Color(0xFF262626),
    this.iconColor = Colors.black87,
    this.boxSize = 48,
    this.boxBackgroundColor = const Color(0x33000000),
  });

  @override
  Widget build(BuildContext context) {
    final titleSize = boxSize == 40 ? 18.0 : 24.0;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: boxSize,
          height: boxSize,
          decoration: BoxDecoration(
            color: boxBackgroundColor,
            borderRadius: BorderRadius.circular(14),
          ),
          alignment: Alignment.center,
          child: Icon(Icons.explore, color: iconColor, size: boxSize * 0.62),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'English',
              style: GoogleFonts.playfairDisplay(
                fontSize: titleSize,
                height: 1.3,
                color: primaryTextColor,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              'Explorer',
              style: GoogleFonts.montserrat(
                fontSize: 12,
                color: secondaryTextColor,
                letterSpacing: 1.1,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        )
      ],
    );
  }
}
