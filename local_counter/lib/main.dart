import 'package:flutter/material.dart';
import 'local_counter.dart'; // import halaman local counter

void main() {
  runApp(const MyApp());
}

/// Entry point aplikasi Local Counter
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Local Counter App',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const LocalCounterPage(), // halaman utama: local counter
    );
  }
}
