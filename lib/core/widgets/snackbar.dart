import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

SnackBar errorSnackBar(String message) {
  return SnackBar(
    content: Row(
      children: [
        Icon(Icons.error_outline, color: Colors.white),
        SizedBox(width: 6),
        Expanded(
          child: Text(
            message,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: GoogleFonts.roboto(
              color: Colors.white,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    ),
    backgroundColor: Colors.red,
  );
}

SnackBar successSnackBar(String message) {
  return SnackBar(
    content: Text(
      message,
      style: GoogleFonts.roboto(
        color: Colors.white,
        fontWeight: FontWeight.w400,
      ),
    ),
    backgroundColor: Colors.green,
  );
}
