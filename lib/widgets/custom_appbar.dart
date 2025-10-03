import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

AppBar buildCustomAppBar() {
  return AppBar(
    iconTheme: const IconThemeData(color: Colors.white),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(20),
        bottomRight: Radius.circular(20),
      ),
    ),
    backgroundColor: const Color.fromARGB(255, 67, 84, 118),
    title: Text(
      'University of Sharjah',
      style: TextStyle(
        color: Colors.white,
        fontSize: 32,
        fontFamily: GoogleFonts.imbue().fontFamily,
      ),
    ),
    centerTitle: true,
    elevation: 0,
    actions: [
      PopupMenuButton(
        icon: const Icon(Icons.more_vert, color: Colors.white),
        itemBuilder: (context) => [
          const PopupMenuItem(
            child: Row(
              children: [
                Icon(Icons.person, color: Colors.black),
                SizedBox(width: 8),
                Text('Profile'),
              ],
            ),
          ),
          const PopupMenuItem(
            child: Row(
              children: [
                Icon(Icons.logout, color: Colors.black),
                SizedBox(width: 8),
                Text('Logout'),
              ],
            ),
          ),
        ],
      ),
    ],
  );
}
