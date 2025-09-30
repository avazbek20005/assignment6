import 'package:flutter/material.dart';
import 'tasks.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lab 6 Tasks',
      theme: ThemeData(primarySwatch: Colors.blue),
      // 👇 Change the home widget here to test different tasks
      home: const Task1Section1(),
    );
  }
}
