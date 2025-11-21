import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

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

                // Тепер стиль береться з ThemeData.textTheme.headlineMedium
                Text(
                  "Sign up",
                  style: Theme.of(context).textTheme.headlineMedium,
                ),

                const SizedBox(height: 30),

                const TextField(
                  decoration: InputDecoration(
                    labelText: 'Name',
                  ),
                ),

                const SizedBox(height: 15),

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
                  child: const Text("Sign up"),
                ),

                const SizedBox(height: 10),

                OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Back"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
