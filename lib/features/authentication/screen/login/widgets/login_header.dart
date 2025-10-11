import 'package:flutter/material.dart';

class TLoginHeader extends StatelessWidget {
  final bool dark;
  const TLoginHeader({required this.dark, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Sphere',
          style: TextStyle(
            fontSize: 64,
            fontFamily: 'Cursive', // Ensure to add this font in pubspec.yaml
            color: dark ? Colors.white : Colors.black,
          ),
        ),
        const SizedBox(height: 24),

        const CircleAvatar(
          radius: 45,
          backgroundImage: AssetImage('assets/logos/eL752LhtQFWMDUH1MZWy0g.jpeg'), // Replace with your logo asset
        ),
        const SizedBox(height: 40),
        const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'English(us)',
            style: TextStyle(color: Colors.grey),
          ),

        ),
      ],
    );
  }
}