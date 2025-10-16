import 'package:flutter/material.dart';

import 'app_routes.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  @override
  Widget build(BuildContext context) {
    TextEditingController? passwordController;
    TextEditingController? usernameController;
    bool isLoading = false;
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF00FFB0), // Mint Neon
              Color(0xFF00FFC6), // Aqua Neon
              Color(0xFF00D5FF), // Cyan Light
              Color(0xFF00A3FF), // Sky Blue
              Color(0xFF0078FF), // Deep Blue
              Color(0xFF0058A8), // Blue Shade
              Color(0xFF002D52), // Dark Navy
              Color(0xFF001E3C), // Space Blue
              Color(0xFF000D1F), // Deep Space
              Color(0xFF00060F), // Near Black
              Color(0xFF00060F), // Near Black
              Color(0xFF00060F), // Near Black
              Color(0xFF00060F), // Near Black
              Color(0xFF00060F), // Near Black
              Color(0xFF00060F), // Near Black
              Color(0xFF00060F), // Near Black
              Color(0xFF00060F), // Near Black
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            SizedBox(height: 100),
            Image.asset("assets/images/vee_logo.png", width: 300, height: 300),
            Text(
              "Virtual    Entity    Engine ",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              child: TextField(
                controller: usernameController,
                keyboardType: TextInputType.emailAddress,
                style: const TextStyle(color: Colors.white, fontSize: 18),
                cursorColor: Colors.white,
                decoration: InputDecoration(
                  hintText: 'Name',
                  hintStyle: TextStyle(color: Colors.white.withOpacity(0.6)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(
                      color: Colors.white.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(
                      color: Colors.white.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: Colors.blueAccent, width: 2),
                  ),
                  fillColor: Colors.transparent,
                  filled: true,
                ),
              ),
            ),
            SizedBox(height: 20),
            // Password Field
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              child: TextField(
                controller: passwordController,
                obscureText: true,
                style: const TextStyle(color: Colors.white, fontSize: 18),
                cursorColor: Colors.white,
                decoration: InputDecoration(
                  hintText: 'Email',
                  hintStyle: TextStyle(color: Colors.white.withOpacity(0.6)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(
                      color: Colors.white.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(
                      color: Colors.white.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: Colors.blueAccent, width: 2),
                  ),
                  fillColor: Colors.transparent,
                  filled: true,
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: Color(0xFF00FFB0), // Mint Neon
                ),
                onPressed: isLoading
                    ? null
                    : () {
                        Navigator.pushNamed(context, AppRoutes.home);
                      },
                child: isLoading
                    ? CircularProgressIndicator()
                    : Text('Login', style: TextStyle(fontSize: 18)),
              ),
            ),
            SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              child: TextField(
                controller: usernameController,
                keyboardType: TextInputType.emailAddress,
                style: const TextStyle(color: Colors.white, fontSize: 18),
                cursorColor: Colors.white,
                decoration: InputDecoration(
                  hintText: 'Password',
                  hintStyle: TextStyle(color: Colors.white.withOpacity(0.6)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(
                      color: Colors.white.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(
                      color: Colors.white.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: Colors.blueAccent, width: 2),
                  ),
                  fillColor: Colors.transparent,
                  filled: true,
                ),
              ),
            ),

            SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: Color(0xFF00FFB0), // Mint Neon
                ),
                onPressed: isLoading
                    ? null
                    : () {
                        Navigator.pushNamed(context, AppRoutes.home);
                      },
                child: Text('Sign In', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
    ;
  }
}
