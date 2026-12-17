import 'package:flutter/material.dart';
import '../models/task.dart';

class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add · 67101865')),
      body: TextField(
        onSubmitted: (text) {
          final t = text.trim();
          if (t.isEmpty) return;
          Navigator.pop(context, Task(t));
        },
      ),
    );
  }
}