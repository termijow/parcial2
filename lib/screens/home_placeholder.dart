import 'package:flutter/material.dart';

class HomePlaceholder extends StatelessWidget {
  const HomePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    final String username = ModalRoute.of(context)?.settings.arguments as String? ?? "Usuario";

    return Scaffold(
      appBar: AppBar(title: const Text("Inicio")),
      body: Center(
        child: Column(
          children: [
            Text(
              "Hola $username",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          const Spacer(),
            const SizedBox(height: 20),

                if (_showImage)
                  Image.network(
                    'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
                    height: 200,
                  ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () => setState(() => _showImage = !_showImage),
                  child: Text(_showImage ? "Ocultar Imagen" : "Mostrar Imagen"),
                ),
          ],
        ),
      ),
    );
  }
}