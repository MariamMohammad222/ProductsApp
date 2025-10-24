import 'package:flutter/material.dart';
import 'package:flutter_application_2/SignIn.dart';
import 'package:flutter_application_2/home.dart';
import 'package:flutter_application_2/products.dart';
import 'package:flutter_application_2/signUpPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    
      home:MyHome()
    );
  }
}

