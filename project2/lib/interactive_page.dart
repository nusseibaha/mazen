import 'package:flutter/material.dart';

class InteractivePage extends StatefulWidget {
  const InteractivePage({super.key});

  @override
  _InteractivePageState createState() => _InteractivePageState();
}

class _InteractivePageState extends State<InteractivePage> {
  String message = 'Welcome to Flutter!';
  int counter = 0;

  void updateMessage() {
    setState(() {
      message = 'Button Pressed!';
      counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Interactive UI'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(message),
            Text("$counter"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: updateMessage,
              child: const Text('Press Me'),
            ),
          ],
        ),
      ),
    );
  }
}
