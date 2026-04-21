import 'package:flutter/material.dart';
import 'package:parcial2/widgets/primary_button.dart';

class HomePlaceholder extends StatefulWidget {
  const HomePlaceholder({super.key});

  @override
  State<HomePlaceholder> createState() => _HomePlaceholderState();
}

class _HomePlaceholderState extends State<HomePlaceholder> {
  bool _showImage = false;

  @override
  Widget build(BuildContext context) {
    final String username = ModalRoute.of(context)?.settings.arguments as String? ?? "Usuario";

    return Scaffold(
      appBar: AppBar(title: const Text("Inicio")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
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
                'https://i0.wp.com/ciudadanosenred.com.mx/wp-content/uploads/2022/11/pioli%CC%81n-2.jpeg',
                height: 200,
            ),
            const SizedBox(height: 10),
            PrimaryButton(
              text: "mostrar imagen",
              onPressed: () => setState(() => _showImage = !_showImage),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}

            // if (_showImage)
            //   Image.network(
            //     'https://i0.wp.com/ciudadanosenred.com.mx/wp-content/uploads/2022/11/pioli%CC%81n-2.jpeg',
            //     height: 200,
            //   ),
            // const SizedBox(height: 10),
            // ElevatedButton(
            //   onPressed: () => setState(() => _showImage = !_showImage),
            //   child: Text(_showImage ? "Ocultar Imagen" : "Mostrar Imagen"),
            // ),