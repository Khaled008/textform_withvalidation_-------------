import 'package:flutter/material.dart';

class EmailField extends StatelessWidget {
  const EmailField({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: TextFormField(
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          labelText: 'Enter your university email',
          prefixIcon: const Icon(Icons.email_outlined),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter a valid email';
          } else if (!value.contains('@')) {
            return 'Your email should contain @';
          } else if (!value.contains('.')) {
            return 'Your email should contain .';
          }
          return null;
        },
      ),
    );
  }
}
