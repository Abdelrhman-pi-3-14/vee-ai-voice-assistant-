import 'package:firebase_auth/firebase_auth.dart';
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
    TextEditingController? emailController;
    FirebaseAuth _auth = FirebaseAuth.instance;
    bool isLoading = false;

    Future<void> signIn() async {
      setState(() {
        isLoading = true;
      });
      try {
        final UserCredential userCredential = await _auth
            .signInWithEmailAndPassword(
              email: emailController!.text,
              password: passwordController!.text,
            );
        // update the user name after sing up
        await userCredential.user!.updateDisplayName(usernameController!.text);
        // show a toast
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Sign in successfully")));
        Navigator.pushNamed(context, AppRoutes.home);
      } on FirebaseAuthException catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      } finally {
        setState(() {
          isLoading = false;
        });
      }
    }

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
        child: SingleChildScrollView(
          child: Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 24, top: 34),
                  child: IconButton(
                    color: Colors.black,
                    iconSize: 34,
                    icon: Icon(Icons.arrow_back),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ),

              SizedBox(height: 50),
              Image.asset(
                "assets/images/vee_logo.png",
                width: 300,
                height: 300,
              ),
              Text(
                "Virtual    Entity    Engine ",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              // Name Field
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 24,
                ),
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
                      borderSide: BorderSide(
                        color: Colors.blueAccent,
                        width: 2,
                      ),
                    ),
                    fillColor: Colors.transparent,
                    filled: true,
                  ),
                ),
              ),
              SizedBox(height: 20),
              // Password Field
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 24,
                ),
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
                      borderSide: BorderSide(
                        color: Colors.blueAccent,
                        width: 2,
                      ),
                    ),
                    fillColor: Colors.transparent,
                    filled: true,
                  ),
                ),
              ),
              SizedBox(height: 20),
              // Email Field
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 24,
                ),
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
                      borderSide: BorderSide(
                        color: Colors.blueAccent,
                        width: 2,
                      ),
                    ),
                    fillColor: Colors.transparent,
                    filled: true,
                  ),
                ),
              ),
              SizedBox(height: 16),
              // Sign In Button
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 24,
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: Color(0xFF00FFB0), // Mint Neon
                  ),
                  onPressed: isLoading
                      ? null
                      : () {
                          signIn();
                        },
                  child: Text('Sign In', style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
