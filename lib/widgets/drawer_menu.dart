import 'package:flutter/material.dart';

class DrawerMenu extends StatelessWidget {
  const DrawerMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.blueGrey[100],
      width: 250,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            height: 150,
            padding: const EdgeInsets.fromLTRB(24.0, 0, 16.0, 24.0),
            alignment: Alignment.bottomLeft,
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 67, 84, 118),
            ),
            child: const Text(
              'Menu',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
