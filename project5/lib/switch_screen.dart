import 'package:flutter/material.dart';

class CheckboxSwitchScreen extends StatefulWidget {
  const CheckboxSwitchScreen({super.key});

  @override
  State<CheckboxSwitchScreen> createState() => _CheckboxSwitchScreenState();
}

class _CheckboxSwitchScreenState extends State<CheckboxSwitchScreen> {
  bool _isChecked = false;
  bool _isOn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkbox & Switch Concept')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Checkbox (
                  value: _isChecked,
                  onChanged: (bool? value) {
                    setState(() {
                      _isChecked = value!;
                    });
                  },
                ),
                Text(_isChecked ? 'Checked' : 'Unchecked'),
              ],
            ),

            const SizedBox(height: 50),


            const SizedBox(height: 10),
            Switch(
              value: _isOn,
              onChanged: (bool value) {
                setState(() {
                  _isOn = value;
                });
              },
            ),
            Text(_isOn ? 'Switch is ON' : 'Switch is OFF'),
          ],
        ),
      ),
    );
  }
}