import 'package:flutter/material.dart';

class ExpandedExample extends StatelessWidget {
  const ExpandedExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Expanded Example")),
      body: Row(
        children: [
          Expanded(
            flex: 2,
            child: Container(color: Colors.red, height: 50),
          ),
          Expanded(
            flex: 1,
            child: Container(color: Colors.green, height: 50),
          ),
        ],
      ),
    );
  }
}
