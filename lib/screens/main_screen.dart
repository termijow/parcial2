import 'package:flutter/material.dart';
import '../widgets/primary_button.dart';
import '../widgets/social_button.dart';
import '../widgets/social_button_facebook.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _showImage = true;

  void _simulateGoogleLogin() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Acceso con Google Exitoso')),
      );
      Navigator.pushReplacementNamed(context, '/home');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 20),
                const Spacer(),
                PrimaryButton(
                  text: "Iniciar Sesión",
                  onPressed: () {
                    Navigator.pushNamed(context, '/login');
                  },
                ),
                const SizedBox(height: 15),
                PrimaryButton(
                  text: "Registrate",
                  onPressed: () {
                    Navigator.pushNamed(context, '/register');
                  },
                ),
                const Spacer(),
                SocialButton(text: "Google", onPressed: _simulateGoogleLogin),
                const SizedBox(height: 15),
                SocialButtonFacebook(text: "Facebook", onPressed: _simulateGoogleLogin),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
