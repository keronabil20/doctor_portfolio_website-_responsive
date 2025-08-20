import 'package:flutter/material.dart';

class WhatsAppFloat extends StatelessWidget {
  const WhatsAppFloat({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        // Add WhatsApp action here
      },
      backgroundColor: const Color(0xFF25D366),
      child: const Icon(Icons.message, color: Colors.white),
    );
  }
}
