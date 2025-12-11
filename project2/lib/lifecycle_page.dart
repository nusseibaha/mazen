import 'package:flutter/material.dart';

class LifecyclePage extends StatefulWidget {
  const LifecyclePage({super.key});

  @override
  _LifecyclePageState createState() => _LifecyclePageState();
}

class _LifecyclePageState extends State<LifecyclePage> {
  @override
  void initState() {
    super.initState();
    print("initState called");
  }

  @override
  void dispose() {
    print("dispose called");
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print("build called");

    return Scaffold(
      appBar: AppBar(
        title: const Text('Stateful Widget Lifecycle'),
      ),
      body: const Center(
        child: Text('Check the console for lifecycle methods.'),
      ),
    );
  }
}
