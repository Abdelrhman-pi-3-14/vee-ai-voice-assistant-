import 'package:ai_pet/presentation/pages/sign_in_page.dart';
import 'package:ai_pet/presentation/pages/splash_screen.dart';
import 'package:flutter/cupertino.dart';

import 'log_in.dart';
import 'chat_page.dart';
import 'home_page.dart';

class AppRoutes {
  static const String home = '/';
  static const String splash = '/splash';
  static const String settings = '/settings';
  static const String about = '/about';
  static const String help = '/help';
  static const String chat = '/chat';
  static const String auth = '/auth';
  static const String signin = '/signin';

  static Map<String, WidgetBuilder> routes() {
    return {
      splash: (context) => const SplashScreen(),
      home: (context) => const HomePage(),
      /*   settings: (context) => const SettingsPage(),
      about: (context) => const AboutPage(),
      help: (context) => const HelpPage(),*/
      chat: (context) => const ChatPage(),
      auth: (context) => const AuthPage(),
      signin: (context) => const SignInPage(),
    };
  }
}
