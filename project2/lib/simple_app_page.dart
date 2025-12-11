import 'package:flutter/material.dart';

class SimpleAppPage extends StatelessWidget {
  const SimpleAppPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Simple App Example")),
      body: const Center(
        child: Text(
          'Salam, Guys!, this is nusaybah',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
