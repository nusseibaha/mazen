import 'package:flutter/material.dart';
import 'basic_second_screen.dart';


class BasicNavigationConceptScreen extends StatefulWidget {
  const BasicNavigationConceptScreen({super.key});

  @override
  State<BasicNavigationConceptScreen> createState() => _BasicNavigationConceptScreenState();
}

class _BasicNavigationConceptScreenState extends State<BasicNavigationConceptScreen> {
  final TextEditingController _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Basic Navigation Concept')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _textController,
              decoration: const InputDecoration(labelText: 'Enter data to pass'),
            ),
            const SizedBox(height: 20),

            // Push with data
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BasicSecondScreen(data: _textController.text),
                  ),
                );
              },
              child: const Text('Go to Second Screen (Pass Data)'),
            ),
            const SizedBox(height: 20),

            // Push with result
           
          ],
        ),
      ),
    );
  }
}