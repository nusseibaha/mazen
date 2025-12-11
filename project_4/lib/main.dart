import 'package:flutter/material.dart';

import 'LayoutExample.dart';
import 'row_example.dart';
import 'expanded_example.dart';
import 'stack_example.dart';
import 'listview_example.dart';
import 'profile_layout.dart';
import 'custom_widget_stateless.dart';
import 'custom_widget_stateful.dart';

void main() {
  runApp(const LayoutExamplesApp());
}

class LayoutExamplesApp extends StatelessWidget {
  const LayoutExamplesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Layout Examples",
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
      appBar: AppBar(title: const Text("Flutter Layout Examples")),
      body: ListView(
        children: [
          item(context, "LayoutExample ", const ContainerExample()),
          item(context, "Row Example", const RowExample()),
          item(context, "Expanded Example", const ExpandedExample()),
          item(context, "Stack Example", const StackExamplePage()),
          item(context, "ListView Example", const ListViewExample()),
          item(context, "Profile Layout (Assets)", const ProfileLayout()),
          item(context, "Custom Stateless Widget", const CustomStatelessDemo()),
          item(context, "Custom Stateful Widget", const CustomStatefulDemo()),
        ],
      ),
    );
  }

  Widget item(BuildContext context, String title, Widget page) {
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
