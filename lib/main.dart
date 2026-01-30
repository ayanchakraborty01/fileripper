import 'package:flutter/material.dart';
import 'package:fileripper/screens/login_screen.dart';

void main() {
  runApp( fileripper());
}

class fileripper extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark().copyWith(
        primaryColor: Color(0xD60A0118),
        scaffoldBackgroundColor: Color(0xD60A0118),
      ),
      home: loginScreen(),
    );
  }
}

