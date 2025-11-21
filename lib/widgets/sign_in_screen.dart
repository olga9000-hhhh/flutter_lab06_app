import 'package:flutter/material.dart';
import 'signup_screen.dart';
import 'reset_password_screen.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Image.asset('assets/img/logo.png', height: 140),

                const SizedBox(height: 20),

                // Заголовок береться з ThemeData.textTheme.headlineMedium
                Text(
                  "Authorization",
                  style: Theme.of(context).textTheme.headlineMedium,
                ),

                const SizedBox(height: 30),

                // TextField стилізується InputDecorationTheme із ThemeData
                const TextField(
                  decoration: InputDecoration(
                    labelText: 'Login',
                  ),
                ),

                const SizedBox(height: 15),

                const TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Password',
                  ),
                ),

                const SizedBox(height: 20),

                // ElevatedButton стилізується ElevatedButtonThemeData із ThemeData
                ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (ctx) => const AlertDialog(
                        title: Text("Message"),
                        content: Text("Need to implement"),
                      ),
                    );
                  },
                  child: const Text("Login"),
                ),

                const SizedBox(height: 10),

                // OutlinedButton – стиль із ThemeData
                OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignupScreen(),
                      ),
                    );
                  },
                  child: const Text("Sign up"),
                ),

                // TextButton – теж з ThemeData
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ResetPasswordScreen(),
                      ),
                    );
                  },
                  child: const Text("Reset password"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
