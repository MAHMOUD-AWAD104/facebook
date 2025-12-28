import 'package:flutter/material.dart';

class NavIcon extends StatelessWidget {
  final IconData icon;
  final bool isActive;

  const NavIcon({super.key, required this.icon, this.isActive = false});

  @override
  Widget build(BuildContext context) {
    return Icon(
      icon,
      size: 28,
      color: isActive ? const Color(0xFF1877F2) : Colors.grey[600],
    );
  }
}
