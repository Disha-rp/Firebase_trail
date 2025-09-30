import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:playerapp_demo/custom_snackbar.dart';
import 'package:playerapp_demo/home_screen.dart';
import 'package:playerapp_demo/signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Login", style: TextStyle(fontSize: 40)),
            SizedBox(height: 30),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                hintText: "Email",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(
                hintText: "Password",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () async {
                if (emailController.text.trim().isNotEmpty &&
                    passwordController.text.trim().isNotEmpty) {
                  try {
                    UserCredential userCredentialObj = await _firebaseAuth
                        .signInWithEmailAndPassword(
                          email: emailController.text,
                          password: passwordController.text,
                        );

                    log("User Credentials: $userCredentialObj");
                    log("User: ${userCredentialObj.user}");

                    log("User Id: ${userCredentialObj.user!.uid}");
                    CustomSnackbar().showCustomSnackbar(
                      context,
                      "Login Successful!",
                      bgColor: Colors.green,
                    );

                    ///CLEAR CONTROLLERS
                    emailController.clear();
                    passwordController.clear();
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (context) {
                          return HomeScreen();
                        },
                      ),
                    );
                  } on FirebaseAuthException catch (error) {
                    CustomSnackbar().showCustomSnackbar(
                      context,
                      error.message!,
                      bgColor: Colors.red,
                    );
                  }
                } else {
                  CustomSnackbar().showCustomSnackbar(
                    context,
                    "Enter valid data.",
                    bgColor: Colors.red,
                  );
                }
              },
              child: Text("Login"),
            ),
            SizedBox(height: 20),
            TextButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) {
                      return SignupScreen();
                    },
                  ),
                );
              },
              child: Text("New user? Sign Up", style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ),
    );
  }
}
