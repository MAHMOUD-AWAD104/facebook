import 'package:facebook/Home/login_screen.dart';
import 'package:facebook/Home/HomeScreen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(FaceBook());
}

class FaceBook extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FacebookHomeScreen(),
    );
  }
}
