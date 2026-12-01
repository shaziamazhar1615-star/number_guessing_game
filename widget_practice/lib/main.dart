
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("My First App"),
          backgroundColor: Colors.blue,
          centerTitle: true,
          actions: [
            Icon(Icons.search),
            SizedBox(width: 15),
          ],
        ),
        body: const Center(
          child: Text("Welcome to Flutter"),
        ),
      ),
    );
  }
}
