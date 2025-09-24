import 'package:flutter/material.dart';

void main() {
  // Menjalankan aplikasi Flutter
  runApp(const MyApp());
}

// Widget utama aplikasi
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Hilangkan banner debug
      title: 'Local Counter App',        // Judul aplikasi
      theme: ThemeData(
        primarySwatch: Colors.teal,      // Tema warna utama aplikasi
      ),
      home: const LocalCounterPage(),    // Menampilkan halaman counter lokal
    );
  }
}

// Halaman StatefulWidget untuk counter dengan local state
class LocalCounterPage extends StatefulWidget {
  const LocalCounterPage({super.key});

  @override
  State<LocalCounterPage> createState() => _LocalCounterPageState();
}

// State class untuk LocalCounterPage
class _LocalCounterPageState extends State<LocalCounterPage> {
  int _counter = 0; // Variabel counter lokal

  // Fungsi untuk menambah nilai counter
  void _increment() {
    setState(() {
      _counter++;
    });
  }

  // Fungsi untuk mengurangi nilai counter (tidak boleh < 0)
  void _decrement() {
    setState(() {
      if (_counter > 0) _counter--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Local State Counter'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Your Counter:', // Label counter
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 16),
            // Menampilkan nilai counter dengan animasi
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: Text(
                '$_counter',                   // Nilai counter
                key: ValueKey<int>(_counter),  // Key untuk animasi
                style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal),
              ),
            ),
            const SizedBox(height: 32),
            // Tombol increment dan decrement
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  heroTag: 'decrement',
                  onPressed: _decrement,       // Panggil fungsi decrement
                  backgroundColor: Colors.redAccent,
                  child: const Icon(Icons.remove),
                ),
                const SizedBox(width: 24),
                FloatingActionButton(
                  heroTag: 'increment',
                  onPressed: _increment,       // Panggil fungsi increment
                  backgroundColor: Colors.greenAccent,
                  child: const Icon(Icons.add),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
