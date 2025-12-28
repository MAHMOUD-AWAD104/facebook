import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  final String image;
  final double radius;

  const ProfileAvatar({super.key, required this.image, this.radius = 20});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(radius: radius, backgroundImage: AssetImage(image));
  }
}
