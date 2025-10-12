import 'package:flutter/material.dart';
import 'dart:async';
import 'home_page.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  bool isDark = false;

  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Stack(
        fit: StackFit.expand,
        children: [
         Image.asset(
           isDark ? 'assets/images/vee_dark_splash_screen.png' : 'assets/images/vee_light_splash_screen.png',
           fit: BoxFit.cover,
         ),
          Center(
            child: Image.asset('assets/images/vee_logo.png')
          )

        ],

      ),
    );
  }
}
