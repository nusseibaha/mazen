import 'package:flutter/material.dart';

class InputControllerScreen extends StatefulWidget {
  const InputControllerScreen({super.key});

  @override
  State<InputControllerScreen> createState() => _InputControllerScreenState();
}

class _InputControllerScreenState extends State<InputControllerScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _printText() {
    print('Text entered: ${_controller.text}');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Text entered: ${_controller.text}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TextField & Controller Concept')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('الاسم', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Enter your name',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),
            const SizedBox(height: 10),

            TextField(
              controller: _controller,
              decoration: const InputDecoration(labelText: 'Enter some text'),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _printText,
              child: const Text('Print Text'),
            ),
            const SizedBox(height: 20),


          ],
        ),
      ),
    );
  }
}