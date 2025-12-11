import 'package:flutter/material.dart';

class RowExample extends StatelessWidget {
  const RowExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Row Example")),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [
          Icon(Icons.star, color: Colors.red),
          Icon(Icons.star, color: Colors.green),
          Icon(Icons.star, color: Colors.blue),
        ],
      ),
    );
  }
}
