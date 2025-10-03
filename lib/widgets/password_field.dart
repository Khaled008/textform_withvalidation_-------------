import 'package:flutter/material.dart';

class PasswordField extends StatelessWidget {
  final bool passwordVisible;
  final VoidCallback onToggle;

  const PasswordField({
    super.key,
    required this.passwordVisible,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: TextFormField(
        obscureText: !passwordVisible,
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          labelText: 'Enter your password',
          prefixIcon: const Icon(Icons.password),
          suffixIcon: IconButton(
            icon: Icon(
              passwordVisible ? Icons.visibility : Icons.visibility_off,
            ),
            onPressed: onToggle,
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter a valid password';
          } else if (value.length < 8) {
            return 'Password must be at least 8 characters long';
          } else if (!value.contains(RegExp(r'[A-Z]'))) {
            return 'Password must contain at least one uppercase letter';
          } else if (!value.contains(RegExp(r'[a-z]'))) {
            return 'Password must contain at least one lowercase letter';
          } else if (!value.contains(RegExp(r'[0-9]'))) {
            return 'Password must contain at least one digit';
          }
          return null;
        },
      ),
    );
  }
}
