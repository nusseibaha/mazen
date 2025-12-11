import 'package:flutter/material.dart';

class BasicSecondScreen extends StatelessWidget {
  final String data;

  const BasicSecondScreen({super.key, this.data = "No Data Received"});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Second Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Received Data: $data', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Go back (Navigator.pop)'),
            ),
          ],
        ),
      ),
    );
  }
}