import 'package:flutter/material.dart';

class SocialButtonFacebook extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const SocialButtonFacebook({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 50),
        side: const BorderSide(color: Colors.grey),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      icon: const Icon(Icons.facebook_rounded, size: 30, color: Colors.blue),
      label: Text(text, style: const TextStyle(color: Colors.black)),
      onPressed: onPressed,
    );
  }
}