import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Widget utama aplikasi
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Local Reorderable Counter with Color',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const LocalCounterPage(),
    );
  }
}

// Halaman counter lokal dengan banyak counter
class LocalCounterPage extends StatefulWidget {
  const LocalCounterPage({super.key});

  @override
  State<LocalCounterPage> createState() => _LocalCounterPageState();
}

class _LocalCounterPageState extends State<LocalCounterPage> {
  List<int> counters = [0, 0, 0]; // List counter lokal
  List<Color> colors = [Colors.teal, Colors.orange, Colors.purple]; // Warna tiap counter

  // Increment counter
  void _increment(int index) {
    setState(() {
      counters[index]++;
    });
  }

  // Decrement counter
  void _decrement(int index) {
    setState(() {
      if (counters[index] > 0) counters[index]--;
    });
  }

  // Reorder list
  void _reorder(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex--;
      final counterItem = counters.removeAt(oldIndex);
      final colorItem = colors.removeAt(oldIndex);
      counters.insert(newIndex, counterItem);
      colors.insert(newIndex, colorItem);
    });
  }

  // Ubah warna counter
  void _changeColor(int index) async {
    Color? picked = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Pick a color'),
        content: Wrap(
          spacing: 8,
          children: Colors.primaries.map((c) {
            return GestureDetector(
              onTap: () => Navigator.pop(context, c),
              child: Container(width: 30, height: 30, color: c),
            );
          }).toList(),
        ),
      ),
    );
    if (picked != null) {
      setState(() {
        colors[index] = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Local Reorderable Counter'),
        centerTitle: true,
      ),
      body: ReorderableListView.builder(
        itemCount: counters.length,
        onReorder: _reorder,
        padding: const EdgeInsets.symmetric(vertical: 16),
        itemBuilder: (context, index) {
          return Card(
            key: ValueKey('counter_$index'),
            color: colors[index].withOpacity(0.4),
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: ListTile(
              leading: const Icon(Icons.drag_handle),
              title: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, anim) =>
                    ScaleTransition(scale: anim, child: child),
                child: Text(
                  '${counters[index]}',
                  key: ValueKey(counters[index]),
                  style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove, color: Colors.redAccent),
                    onPressed: () => _decrement(index),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add, color: Colors.greenAccent),
                    onPressed: () => _increment(index),
                  ),
                  IconButton(
                    icon: const Icon(Icons.color_lens, color: Colors.black54),
                    onPressed: () => _changeColor(index),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            counters.add(0);
            colors.add(Colors.teal);
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
