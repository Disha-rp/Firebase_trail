import 'package:flutter/material.dart';
import 'package:playerapp_demo/login_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  void navigateToScreen(BuildContext context) {
    Future.delayed(Duration(seconds: 4), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) {
            return LoginScreen();
          },
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    navigateToScreen(context);
    return Scaffold(body: Center(child: Image.asset("assets/cricket_Img.jpg")));
  }
}
