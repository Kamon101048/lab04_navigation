# Lab L4 – Navigation design against requirements (starter)

COE67-332, T4 (taught in W5), PI 2-1. This is the starter project for Lab L4. You build a small
task app with three screens (Home, Add, Detail) from four user stories:
push data into a screen, pop a result back, and log the lifecycle.

The four files from the setup slide already exist, with imports, empty
classes and `// TODO(Step N)` comments at every place you write code.
The app runs now and shows a placeholder text.

## How to run

```
flutter create . --project-name lab04_navigation --platforms=android,web --empty
flutter pub get
flutter run        # pick the Android emulator, or -d chrome
flutter test
```

`flutter create .` only adds the missing platform folders (android/, web/)
and keeps your `lib/` and `test/` as they are. Then run
`git init`, `git add .` and `git commit -m "L4: project skeleton"`.

## Files

| File | What it is |
|---|---|
| `lib/main.dart` | Placeholder app; you replace it in Step 2 |
| `lib/models/task.dart` | Empty `Task` class; you fill it in Step 2 |
| `lib/screens/home_screen.dart` | `HomeScreen` (stful skeleton); Steps 3, 5, 7 |
| `lib/screens/add_screen.dart` | `AddScreen` (stateless skeleton); Step 4 |
| `lib/screens/detail_screen.dart` | `DetailScreen` (stful skeleton); Steps 6, 8 |
| `test/widget_test.dart` | The test-slide cases, skipped until their step is done |

## Steps and TODOs

| Step | Where | TODO |
|---|---|---|
| 1 | paper | Map stories S1–S4 to screens, label the data on each arrow, fill the story → screen → route table |
| 2 | `task.dart`, `main.dart` | Write the `Task` model (`title`, `done`, `status`); replace `main.dart` with `MaterialApp(home: HomeScreen())` |
| 3 | `home_screen.dart` | Add `_tasks` with `Task('Read T4 notes')`; build the Scaffold with AppBar "Lab L4 · [ID]" (your student ID) and a ListView of ListTiles |
| 4 | `add_screen.dart` | TextField whose `onSubmitted` trims, stays on empty input, else `Navigator.pop(context, Task(t))` |
| 5 | `home_screen.dart` | `_openAdd()`: await push of `AddScreen`, check `mounted` and null, `setState` add; FloatingActionButton with `Icons.add` |
| – | | Checkpoint: Home → Add → Home works; commit |
| 6 | `detail_screen.dart` | `final Task task` + `required this.task`; `_done()` pops `true`; Scaffold with "Mark done" button |
| 7 | `home_screen.dart` | `_openDetail(Task t)`: await push of `DetailScreen(task: t)`, set `done` when the result is `true`; ListTile with `subtitle` and `onTap` |
| 8 | `detail_screen.dart` | `AppLifecycleListener` with `onPause`, `initState` and `dispose` that `debugPrint` the lifecycle |

## Tests

`test/widget_test.dart` holds the five test-slide cases (plus a start check and
a back-from-Detail check). Each has `skip: true` and a `TODO(Step N)` comment.
When you finish that step, remove the skip and run `flutter test`.

Every AppBar shows your student ID: Home `'Lab L4 · [ID]'`, Add `'Add · [ID]'`, Detail
`'${t.title} · [ID]'`. Replace `[ID]` with your own ID.

## What to hand in (Google Classroom, by Thursday 23:59 before the T5 class)

Attach each file separately. Every file name starts with your student ID.
Do not zip, and do not hand in the whole project (no `build/`, `.dart_tool/`, `android/`, `ios/`, `pubspec.lock`).

| File | Content |
|---|---|
| `ID_L4_main.dart` | your `lib/main.dart` |
| `ID_L4_task.dart` | your `lib/models/task.dart` |
| `ID_L4_home_screen.dart` | your `lib/screens/home_screen.dart` |
| `ID_L4_add_screen.dart` | your `lib/screens/add_screen.dart` |
| `ID_L4_detail_screen.dart` | your `lib/screens/detail_screen.dart` |
| `ID_L4_S1.png` | Home with ≥ 2 tasks, one of them Done, your ID in the AppBar |
| `ID_L4_S2.png` | Add screen with a title typed, your ID in the AppBar |
| `ID_L4_S3.png` | Detail screen of a task, your ID in the AppBar |
| `ID_L4_S4.png` | your navigation map (a photo of a hand drawing is fine), data on every arrow |
| `ID_L4_answers.md` | start from `answers_template.md`: Q1–Q3, test table with the lifecycle log, AI use |
| link | your Git repo (Add → Link), pushed (any number of commits) |

Late work is always accepted: up to 7 days late −0.2, more than 7 days −0.5, more than 2 weeks −0.9 (from the 2-mark total).
