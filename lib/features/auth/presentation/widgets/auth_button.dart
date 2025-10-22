import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AuthButton extends StatelessWidget {
  const AuthButton({
    super.key,
    required this.text,
    required this.onTap,
    required this.decoration,
    required this.textStyle,
    required this.enabled,
  });

  final String text;
  final VoidCallback onTap;
  final BoxDecoration decoration;
  final TextStyle textStyle;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Container(
        decoration: decoration,
        child: Material(
          color: enabled ? Colors.transparent : Colors.grey,
          child: InkWell(
            onTap: enabled ? onTap : null,
            child: Container(
              alignment: Alignment.center,
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              child: Text(
                text,
                style: enabled
                    ? textStyle
                    : textStyle.copyWith(color: Color(0xff404040)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class RegisterButton extends StatelessWidget {
  const RegisterButton({
    super.key,
    required this.text,
    required this.onTap,
    required this.enabled,
  });

  final String text;
  final VoidCallback onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Container(
        decoration: BoxDecoration(color: Colors.white),
        child: Material(
          color: enabled ? Colors.transparent : Colors.grey,
          child: InkWell(
            onTap: enabled ? onTap : null,
            child: Container(
              alignment: Alignment.center,
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              child: Text(
                text,
                style: GoogleFonts.roboto(
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
