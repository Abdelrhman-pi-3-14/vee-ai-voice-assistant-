// main.dart
import 'dart:io';

import 'package:ai_pet/presentation/pages/app_routes.dart';
import 'package:ai_pet/providers/auth_provider.dart';
import 'package:ai_pet/providers/cache_provider.dart';
import 'package:ai_pet/providers/chat_provider.dart';
import 'package:ai_pet/providers/firebase_storge_provider.dart';
import 'package:ai_pet/providers/gemini_provider.dart';
import 'package:ai_pet/providers/voice_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_gemini/flutter_gemini.dart';
import 'package:provider/provider.dart';

import 'core/themes/themes.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // load environment variables
  await dotenv.load(fileName: "vee_ai.env");

  // initialize Gemini
  String apiKey = dotenv.env['GEMINI_API_KEY']!;
  if (apiKey == null) {
    throw Exception("GEMINI_API_KEY is not set in .env file"); // Added ex
    exit(0);
  }
  Gemini.init(apiKey: apiKey);

  // initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // run the app
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    bool isAuth = true;

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => ChatProvider()),
        ChangeNotifierProvider(create: (context) => FireBaseStorgeProvider()),
        ChangeNotifierProvider(create: (context) => GeminiProvider()),
        ChangeNotifierProvider(create: (context) => CacheProvider()),
        ChangeNotifierProvider(create: (context) => VoiceProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme().darkTheme,
        initialRoute: isAuth ? AppRoutes.auth : AppRoutes.splash,
        routes: AppRoutes.routes(),
      ),
    );
  }
}
