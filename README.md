# Simple Task Manager Live Test(Flutter + Provider)

## Structure
```
lib/
  models/
    task.dart            -> Task model (title, isCompleted)
  providers/
    task_provider.dart   -> ChangeNotifier: addTask, deleteTask, toggleTaskCompletion
  widgets/
    task_tile.dart        -> Single task row (checkbox + delete button)
  screens/
    home_screen.dart      -> TextField + Add button + task ListView
  main.dart                -> App entry, wraps app in ChangeNotifierProvider
```

## How state is used
- `context.watch<TaskProvider>()` (via `Consumer<TaskProvider>`) rebuilds the task list whenever tasks change.
- `context.read<TaskProvider>()` is used inside `onPressed` / `onChanged` callbacks to call `addTask`, `deleteTask`, and `toggleTaskCompletion` without triggering a rebuild of the calling widget.

## Run it
1. This is a Flutter project — it doesn't come with the generated `android/`, `ios/`, etc. platform folders (those are normally created by `flutter create`).
2. Easiest way to run: create a fresh Flutter project locally and copy `lib/` and `pubspec.yaml` in:
   ```bash
   flutter create task_manager
   cd task_manager
   # copy lib/ and pubspec.yaml from this zip into place, overwriting the defaults
   flutter pub get
   flutter run
   ```
3. Alternatively, unzip this directly and run `flutter create .` inside the folder to generate the missing platform files, then `flutter pub get` and `flutter run`.
