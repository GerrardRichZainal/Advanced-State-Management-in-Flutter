import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'global_state.dart';

class CounterListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final globalState = Provider.of<GlobalState>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Advanced Counter App'),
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
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: ListTile(
              title: Text(counter.label),
              subtitle: AnimatedSwitcher(
                duration: Duration(milliseconds: 300),
                transitionBuilder: (child, anim) =>
                    ScaleTransition(scale: anim, child: child),
                child: Text(
                  '${counter.value}',
                  key: ValueKey(counter.value),
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(Icons.remove),
                    onPressed: () => globalState.decrementCounter(index),
                  ),
                  IconButton(
                    icon: Icon(Icons.add),
                    onPressed: () => globalState.incrementCounter(index),
                  ),
                  IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () => globalState.removeCounter(index),
                  ),
                  IconButton(
                    icon: Icon(Icons.color_lens),
                    onPressed: () => _pickColor(context, index, globalState),
                  ),
                  IconButton(
                    icon: Icon(Icons.edit),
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
        child: Icon(Icons.add),
      ),
    );
  }

  void _pickColor(BuildContext context, int index, GlobalState globalState) async {
    Color? picked = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Pick a color'),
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

  void _editLabel(BuildContext context, int index, GlobalState globalState) async {
    final controller = TextEditingController(text: globalState.counters[index].label);
    String? newLabel = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit Label'),
        content: TextField(controller: controller),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(context, controller.text), child: Text('Save')),
        ],
      ),
    );
    if (newLabel != null) {
      globalState.updateLabel(index, newLabel);
    }
  }
}
