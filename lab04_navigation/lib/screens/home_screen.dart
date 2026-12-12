import 'package:flutter/material.dart';

import '../models/task.dart';
import 'add_screen.dart';

/// S1: the start screen and the hub of the navigation map.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _tasks = [Task('Read T4 notes')];

  // S2 arrow: push AddScreen, wait for pop(Task). Back gives null.
  Future<void> _openAdd() async {
    final task = await Navigator.push(
      context,
      MaterialPageRoute<Task>(builder: (_) => const AddScreen()),
    );
    if (!mounted || task == null) return;
    setState(() => _tasks.add(task));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab L4 · 67115998')),
      body: ListView(children: [
        for (final t in _tasks) ListTile(title: Text(t.title)),
      ]),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAdd,
        child: const Icon(Icons.add),
      ),
    );
  }
}
