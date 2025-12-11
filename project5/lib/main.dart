import 'package:flutter/material.dart';
import 'controller_screen.dart';
import 'form_screen.dart';
import 'switch_screen.dart';
import 'navigation_screen.dart';
import 'named_routes.dart';
import 'details_screen.dart';
import 'not_found_screen.dart';
import 'selection_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lecture 5 Concepts',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/selection': (context) => const SelectionScreen(),
        '/about': (context) => const SelectionScreen(),
      },

      onGenerateRoute: (RouteSettings settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(
              builder: (context) => const HomeScreenMenu(),
            );
          case '/details':
            final id = settings.arguments as int?;
            return MaterialPageRoute(
              builder: (context) => DetailsScreen(id: id ?? 0),
            );
          default:
            return MaterialPageRoute(
              builder: (context) => const NotFoundScreen(),
            );
        }
      },
    );
  }
}

class HomeScreenMenu extends StatelessWidget {
  const HomeScreenMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(' Concepts Menu')),
      body: ListView(
        children: [
          _buildTile(context, '1. TextField & TextEditingController', const InputControllerScreen()),
          _buildTile(context, '2. Form Validation & TextFormField', const FormValidationScreen()),
          _buildTile(context, '3. Checkbox & Switch', const CheckboxSwitchScreen()),
          _buildTile(context, '4. Basic Navigation ', const BasicNavigationConceptScreen()),
          _buildTile(context, '5. Named Routes & onGenerateRoute', const NamedRoutesConceptScreen()),
        ],
      ),
    );
  }

  Widget _buildCategoryHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, left: 16, right: 16, bottom: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.blueAccent),
      ),
    );
  }

  Widget _buildTile(BuildContext context, String title, Widget screen) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
      },
    );
  }
}
