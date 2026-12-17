import 'package:flutter/material.dart';
import '../models/task.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.task});

  final Task task;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final _app = AppLifecycleListener(
    onPause: () => debugPrint('App: paused'),
  );

  @override
  void initState() {
    super.initState();
    debugPrint('Detail: initState');
  }

  @override
  void dispose() {
    _app.dispose();
    debugPrint('Detail: dispose');
    super.dispose();
  }

  void _done() => Navigator.pop(context, true);

  @override
  Widget build(BuildContext context) {
    final t = widget.task;
    return Scaffold(
      appBar: AppBar(title: Text('${t.title} · 67101865')),
      body: Center(
        child: FilledButton(
          onPressed: _done,
          child: const Text('Mark done'),
        ),
      ),
    );
  }
}