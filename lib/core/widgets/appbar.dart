import 'dart:ui';
import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';

AppBar customAppBar({
  required String title,
  Widget? leading,
  List<Widget>? actions,
}) {
  return AppBar(
    automaticallyImplyLeading: false,
    leading: leading,
    actions: actions,
    title: Text(title),
    flexibleSpace: ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 100.0, sigmaY: 100.0),
        child: Container(
          height: 120,
          decoration: BoxDecoration(
            color: Color(0x03C4C4C4),
            boxShadow: const [
              BoxShadow(
                offset: Offset(0, 1),
                blurRadius: 40,
                color: Color(0x33E3E3E3),
                inset: true,
              ),
              BoxShadow(
                offset: Offset(0, -82),
                blurRadius: 68,
                color: Color(0x4D604490),
                inset: true,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
