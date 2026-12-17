import 'package:flutter/material.dart';
import '../models/task.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _tasks = [Task('Read T4 notes')];

  Future<void> _openAdd() async {
    final task = await Navigator.push<Task>(
      context,
      MaterialPageRoute<Task>(builder: (_) => const AddScreen()),
    );
    if (!mounted || task == null) return;
    setState(() => _tasks.add(task));
  }

  Future<void> _openDetail(Task t) async {
    final done = await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(builder: (_) => DetailScreen(task: t)),
    );
    if (!mounted || done != true) return;
    setState(() => t.done = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab L4 · 67101865')),
      body: ListView(
        children: [
          for (final t in _tasks)
            ListTile(
              title: Text(t.title),
              subtitle: Text(t.status),
              onTap: () => _openDetail(t),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAdd,
        child: const Icon(Icons.add),
      ),
    );
  }
}