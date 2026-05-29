import 'package:coffee_app/screens/auth/Login_form.dart';
import 'package:coffee_app/screens/auth/Register_form.dart';
import 'package:coffee_app/screens/auth/auth_tab_button.dart';
import 'package:flutter/material.dart';

class HomePage2 extends StatefulWidget {
  const HomePage2({super.key});

  @override
  State<HomePage2> createState() => _HomePage2State();
}

enum AuthMode { login, register }

class _HomePage2State extends State<HomePage2> {
  AuthMode authMode = AuthMode.login;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF7B452A),
        title: const Text(
          'CupJoy',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      backgroundColor: Color.fromARGB(255, 245, 243, 240),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 40),
              Center(
                child: Image.asset(
                  'assets/images/Coffee_joy.png',
                  width: 150,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: Container(
                  height: 55,
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Color(0xFFEFDCC3),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: AuthTabButton(
                          title: 'Login',
                          isSelected: authMode == AuthMode.login,
                          onTap: () {
                            setState(() {
                              authMode = AuthMode.login;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: AuthTabButton(
                          title: 'Register',
                          isSelected: authMode == AuthMode.register,
                          onTap: () {
                            setState(() {
                              authMode = AuthMode.register;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              if (authMode == AuthMode.login) const LoginForm(),
              if (authMode == AuthMode.register) const RegisterForm(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
