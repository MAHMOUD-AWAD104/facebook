import 'package:facebook/screens/login_screen.dart';
import 'package:facebook/screens/HomeScreen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(FaceBook());
}

class FaceBook extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: LoginScreen(),
      routes: {
        LoginScreen.routName: (context) => LoginScreen(),
        HomeScreen.routName: (context) => HomeScreen(),
      },
      initialRoute: LoginScreen.routName,
    );
  }
}
