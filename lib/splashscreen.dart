import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:currency_convertor/screens/home_screen.dart';
import 'package:flutter/material.dart';

class Splashscreen extends StatelessWidget {
  const Splashscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      duration: 3000,
      splash: "assets/favicon.png", nextScreen: HomeScreen());
  }
}