import 'package:flutter/material.dart';

class NamedRoutesConceptScreen extends StatelessWidget {
  const NamedRoutesConceptScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = List<int>.generate(5, (index) => index + 1);

    return Scaffold(
      appBar: AppBar(title: const Text('Named Routes Concept')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [

          const SizedBox(height: 20),

          const Text(' pushNamed with Result:', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () async {
              final result = await Navigator.pushNamed(context, '') as bool?;

              if (result != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(result ? 'You selected accept' : 'you selected not to accept')),
                );
              }
            },
            child: const Text('Go '),
          ),

          const Divider(height: 40),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final id = items[index];
              return ListTile(
                title: Text('Item $id'),
                trailing: const Icon(Icons.arrow_forward),
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    '/details',
                    arguments: id,
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}