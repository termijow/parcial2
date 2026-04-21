import 'package:flutter/material.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/primary_button.dart';
import '../widgets/social_button.dart'; // Importante para el flujo de Google

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _obscureText = true;
  final TextEditingController _passController = TextEditingController();

  void _simulateGoogleRegister() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context); // Cierra el loading
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Registro con Google Exitoso')),
      );
      Navigator.pushReplacementNamed(context, '/home');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent, 
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black), // Flecha negra
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Text("Crear Cuenta", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              
              CustomTextField(
                label: "Nombre Completo",
                hint: "Juan Pérez",
                validator: (value) => (value != null && value.isNotEmpty) ? null : "Ingresa tu nombre",
              ),
              const SizedBox(height: 15),

              CustomTextField(
                label: "Correo Electrónico",
                hint: "ejemplo@correo.com",
                validator: (value) => (value != null && value.contains('@')) ? null : "Email inválido",
              ),
              const SizedBox(height: 15),

              CustomTextField(
                label: "Contraseña",
                hint: "******",
                controller: _passController,
                isPassword: _obscureText,
                suffixIcon: IconButton(
                  icon: Icon(_obscureText ? Icons.visibility_off : Icons.visibility),
                  onPressed: () => setState(() => _obscureText = !_obscureText),
                ),
                validator: (value) => (value != null && value.length >= 6) ? null : "Mínimo 6 caracteres",
              ),              
              const SizedBox(height: 15),
              CustomTextField(
                label: "Confirmar Contraseña",
                hint: "******",
                isPassword: _obscureText,
                validator: (value) => value == _passController.text ? null : "Las contraseñas no coinciden",
              ),
              const SizedBox(height: 30),

              PrimaryButton(
                text: "Registrarse",
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Registro exitoso')),
                    );
                    Navigator.pop(context); 
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}