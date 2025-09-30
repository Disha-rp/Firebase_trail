import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:playerapp_demo/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: "AIzaSyBqmXqK9-R74ek5L7nByL9QEGtBMnnwm0Y",
      appId: "1:699193121549:android:c6f5faa77ffc67a2f66e44",
      messagingSenderId: "699193121549",
      projectId: "project1-ff7ad",
    ),
  );
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: SplashScreen());
  }
}
