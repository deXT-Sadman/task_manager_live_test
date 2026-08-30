import 'package:flutter/foundation.dart';
import '../models/task.dart';

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [];

  List<Task> get tasks => _tasks;

  int get totalTasks => _tasks.length;

  int get completedTasksCount =>
      _tasks.where((task) => task.isCompleted).length;

  int get pendingTasksCount => _tasks.where((task) => !task.isCompleted).length;

  void addTask(String title) {
    if (title.trim().isEmpty) return;
    _tasks.add(Task(title: title.trim()));
    notifyListeners();
  }

  void deleteTask(int index) {
    _tasks.removeAt(index);
    notifyListeners();
  }

  void toggleTaskCompletion(int index) {
    _tasks[index].isCompleted = !_tasks[index].isCompleted;
    notifyListeners();
  }
}
