import 'package:flutter/material.dart';

/// Model untuk setiap counter
class CounterModel {
  int value;
  String label;
  Color color;

  CounterModel({
    this.value = 0,
    this.label = 'Counter',
    this.color = Colors.blue,
  });
}

/// GlobalState mengatur semua counter secara global
/// Bisa digunakan untuk tambah, hapus, increment/decrement, ubah warna/label, reorder
class GlobalState extends ChangeNotifier {
  /// List semua counter
  List<CounterModel> counters = [];

  /// Menambah counter baru
  void addCounter() {
    counters.add(CounterModel());
    notifyListeners(); // beri tahu UI untuk refresh
  }

  /// Menghapus counter berdasarkan index
  void removeCounter(int index) {
    if (index >= 0 && index < counters.length) {
      counters.removeAt(index);
      notifyListeners();
    }
  }

  /// Menambah nilai counter tertentu
  void incrementCounter(int index) {
    counters[index].value++;
    notifyListeners();
  }

  /// Mengurangi nilai counter tertentu (tidak boleh < 0)
  void decrementCounter(int index) {
    if (counters[index].value > 0) {
      counters[index].value--;
      notifyListeners();
    }
  }

  /// Mengubah label counter
  void updateLabel(int index, String label) {
    counters[index].label = label;
    notifyListeners();
  }

  /// Mengubah warna counter
  void updateColor(int index, Color color) {
    counters[index].color = color;
    notifyListeners();
  }

  /// Mengubah urutan counter (drag-and-drop)
  void reorder(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    final item = counters.removeAt(oldIndex);
    counters.insert(newIndex, item);
    notifyListeners();
  }
}
