import 'package:flutter/material.dart';

class CounterModel {
  int value;
  String label;
  Color color;

  CounterModel({this.value = 0, this.label = 'Counter', this.color = Colors.blue});
}

class GlobalState extends ChangeNotifier {
  List<CounterModel> counters = [];

  void addCounter() {
    counters.add(CounterModel());
    notifyListeners();
  }

  void removeCounter(int index) {
    if (index >= 0 && index < counters.length) {
      counters.removeAt(index);
      notifyListeners();
    }
  }

  void incrementCounter(int index) {
    counters[index].value++;
    notifyListeners();
  }

  void decrementCounter(int index) {
    if (counters[index].value > 0) {
      counters[index].value--;
      notifyListeners();
    }
  }

  void updateLabel(int index, String label) {
    counters[index].label = label;
    notifyListeners();
  }

  void updateColor(int index, Color color) {
    counters[index].color = color;
    notifyListeners();
  }

  void reorder(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    final item = counters.removeAt(oldIndex);
    counters.insert(newIndex, item);
    notifyListeners();
  }
}
