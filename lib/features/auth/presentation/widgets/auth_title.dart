import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:photo_paint/core/theme/palete.dart';

class AuthTitle extends StatelessWidget {
  const AuthTitle({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.pressStart2p(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: Colors.white,
        shadows: [
          Shadow(
            blurRadius: 25.0,
            color: AppColors.primaryPurple,
            offset: Offset(0, -2),
          ),
          Shadow(
            blurRadius: 25.0,
            color: AppColors.primaryBlue,
            offset: Offset(0, 2),
          ),
        ],
      ),
    );
  }
}
