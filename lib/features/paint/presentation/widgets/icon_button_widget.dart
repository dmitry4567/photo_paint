import 'package:flutter/material.dart';

class IconButtonWidget extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final double iconSize;
  final bool isActive;

  const IconButtonWidget({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.iconSize,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      width: 42,
      height: 42,
      child: Material(
        shape: const CircleBorder(),
        color: isActive
            ? Colors.white.withValues(alpha: 0.4)
            : Colors.white.withValues(alpha: 0.2),
        elevation: 0,
        child: InkWell(
          onTap: onPressed,
          splashColor: Colors.white.withValues(alpha: 0.3),
          customBorder: const CircleBorder(),
          child: Center(
            child: Icon(icon, color: Colors.white, size: iconSize),
          ),
        ),
      ),
    );
  }
}
