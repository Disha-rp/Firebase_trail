import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:playerapp_demo/custom_snackbar.dart';
import 'dart:developer';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Signup", style: TextStyle(fontSize: 40)),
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
                      //CREATE NEW USER
                      UserCredential userCredentialObj = await _firebaseAuth
                          .createUserWithEmailAndPassword(
                            email: emailController.text,
                            password: passwordController.text,
                          );

                      log("User Credentials: $userCredentialObj");
                      CustomSnackbar().showCustomSnackbar(
                        context,
                        "Registered Successfully!",
                        bgColor: Colors.green,
                      );

                      Navigator.of(context).pop();
                    } on FirebaseAuthException catch (error) {
                      log("Error Code: ${error.code}");
                      log("Error Message: ${error.message}");

                      if (error.code.toString() == "invalid-email") {
                        CustomSnackbar().showCustomSnackbar(
                          context,
                          "Enter invalid email id",
                          bgColor: Colors.red,
                        );
                      } else {
                        CustomSnackbar().showCustomSnackbar(
                          context,
                          error.message!,
                          bgColor: Colors.red,
                        );
                      }
                    }
                  } else {
                    CustomSnackbar().showCustomSnackbar(
                      context,
                      "Enter valid data",
                      bgColor: Colors.red,
                    );
                  }
                },
                child: Text("Signup"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
