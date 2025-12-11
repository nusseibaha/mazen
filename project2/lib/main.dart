import 'package:flutter/material.dart';
import 'simple_app_page.dart';
import 'widget_tree_page.dart';
import 'stateless_page.dart';
import 'lifecycle_page.dart';
import 'todo_page.dart';
import 'interactive_page.dart';

void main() {
  runApp(const ExamplesApp());
}

class ExamplesApp extends StatelessWidget {
  const ExamplesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Flutter Examples",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MainMenu(),
    );
  }
}

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Flutter Examples Menu")),
      body: ListView(
        children: [
          listItem(context, "Simple App Example", const SimpleAppPage()),
          listItem(context, "Widget Tree Example", const WidgetTreePage()),
          listItem(context, "Interactive UI Example", const InteractivePage()),
          listItem(context, "Stateless Widget Example", const StatelessPage()),
          listItem(context, "Lifecycle Example", const LifecyclePage()),
          listItem(context, "To-Do App Example", const TodoPage()),
        ],
      ),
    );
  }

  Widget listItem(BuildContext context, String title, Widget page) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
    );
  }
}
