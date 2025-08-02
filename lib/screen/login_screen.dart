import 'package:flutter/material.dart';
import 'package:internportal/core/pages_animation.dart';
import 'package:internportal/core/ui_helper.dart';
import 'package:internportal/screen/bottom_navigationbar_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isLogin = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8E7FE),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 40),
          child: Column(

            mainAxisAlignment: MainAxisAlignment.center,
            
            
            children: [
              SizedBox(height: 30,),
              UiHelper.customText(
                text: "FundRaiser Intern Portal",
                fontSize: 25,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
              ),
              const SizedBox(height: 50),
          
              Card(
                color: Colors.white,
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: UiHelper.customText(
                          text: "Email",
                          fontSize: 16,
                          fontFamily: 'Poppins',
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        decoration: InputDecoration(
                          hintText: "Email",
                          hintStyle: const TextStyle(color: Colors.grey),
                          prefixIcon: const Icon(Icons.mail),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
          
                      Align(
                        alignment: Alignment.centerLeft,
                        child: UiHelper.customText(
                          text: "Password",
                          fontSize: 16,
                          fontFamily: 'Poppins',
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: "Password",
                          hintStyle: const TextStyle(color: Colors.grey),
                          prefixIcon: const Icon(Icons.lock),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
          
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            PagesAnimation(
                              child: BottomNavigationbarScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(250, 50),
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                        ),
                        child: UiHelper.customText(
                          text: isLogin ? "Login" : "Sign Up",
                          fontSize: 16,
                          fontFamily: 'Poppins',
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 10),
          
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          UiHelper.customText(
                            text: isLogin
                                ? "Don't have an account?"
                                : "Already have an account?",
                            fontSize: 14,
                            fontFamily: 'Poppins',
                          ),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                isLogin = !isLogin;
                              });
                            },
                            child: UiHelper.customText(
                              text: isLogin ? "Sign Up" : "Login",
                              fontSize: 14,
                              fontFamily: 'Poppins',
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
