class Task {
  Task(this.title, {this.done = false});

  final String title;
  bool done;

  String get status => done ? 'Done' : 'Open';
}