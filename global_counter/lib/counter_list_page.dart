import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'global_state.dart';

class CounterListPage extends StatelessWidget {
  const CounterListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final globalState = Provider.of<GlobalState>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Global Counter App'),
      ),
      body: ReorderableListView.builder(
        itemCount: globalState.counters.length,
        onReorder: (oldIndex, newIndex) {
          globalState.reorder(oldIndex, newIndex);
        },
        itemBuilder: (context, index) {
          final counter = globalState.counters[index];
          return Card(
            key: ValueKey(counter),
            color: counter.color.withOpacity(0.3),
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: ListTile(
              title: Text(counter.label),
              subtitle: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, anim) =>
                    ScaleTransition(scale: anim, child: child),
                child: Text(
                  '${counter.value}',
                  key: ValueKey(counter.value),
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove),
                    onPressed: () => globalState.decrementCounter(index),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () => globalState.incrementCounter(index),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => globalState.removeCounter(index),
                  ),
                  IconButton(
                    icon: const Icon(Icons.color_lens),
                    onPressed: () => _pickColor(context, index, globalState),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () => _editLabel(context, index, globalState),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => globalState.addCounter(),
        child: const Icon(Icons.add),
      ),
    );
  }

  // Dialog untuk pilih warna counter
  void _pickColor(BuildContext context, int index, GlobalState globalState) async {
    Color? picked = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Pick a color'),
        content: Wrap(
          spacing: 8,
          children: Colors.primaries.map((color) {
            return GestureDetector(
              onTap: () => Navigator.pop(context, color),
              child: Container(width: 30, height: 30, color: color),
            );
          }).toList(),
        ),
      ),
    );
    if (picked != null) {
      globalState.updateColor(index, picked);
    }
  }

  // Dialog untuk edit label counter
  void _editLabel(BuildContext context, int index, GlobalState globalState) async {
    final controller = TextEditingController(text: globalState.counters[index].label);
    String? newLabel = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Label'),
        content: TextField(controller: controller),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(context, controller.text),
              child: const Text('Save')),
        ],
      ),
    );
    if (newLabel != null) {
      globalState.updateLabel(index, newLabel);
    }
  }
}
