import 'dart:async';
import 'package:flutter/material.dart';
import 'home_page.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  bool getIsDark(BuildContext context) =>
      MediaQuery.of(context).platformBrightness == Brightness.dark;

  void _navigate(BuildContext context) {
    Future.delayed(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    _navigate(context);

    final bool isDark = getIsDark(context);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          ColorFiltered(
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.3),
              BlendMode.darken,
            ),
            child: Image.asset(
              isDark
                  ? 'assets/images/vee_dark_splash_screen.png'
                  : 'assets/images/vee_light_splash_screen.png',
              fit: BoxFit.cover,
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/vee_logo.png',
              ),
              const SizedBox(height: 8),
              Image.asset(
                'assets/images/vee_branding.png',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
