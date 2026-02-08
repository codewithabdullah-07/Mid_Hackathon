import 'dart:async';
import 'package:flutter/material.dart';
import 'package:food_couriers/onboard.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Onboard()),
      );
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      
      body: SizedBox.expand(
        child: Image.asset('assets/images/splash.png', ),
      ),
    );
  }
}
