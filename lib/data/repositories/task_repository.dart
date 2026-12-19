import 'package:flutter/foundation.dart';

import '../../domain/models/task.dart';
import '../services/campus_service.dart';

class TaskRepository extends ChangeNotifier {
  final CampusService service;

  TaskRepository(this.service);

  List<Task> _tasks = [];
  Future<void>? _loading;

  List<Task> get tasks => List.unmodifiable(_tasks);

  List<Task> get pendingTasks =>
      _tasks.where((task) => !task.isCompleted).toList();

  List<Task> get completedTasks =>
      _tasks.where((task) => task.isCompleted).toList();

  int get pendingCount => pendingTasks.length;

  Future<void> load() {
    return _loading ??= _fetchTasks();
  }

  Future<void> _fetchTasks() async {
    try {
      _tasks = await service.fetchTasks();
      notifyListeners();
    } catch (_) {
      _loading = null;
      rethrow;
    }
  }

  void toggleTask(String id) {
    _tasks = _tasks.map((task) {
      if (task.id == id) {
        return task.copyWith(isCompleted: !task.isCompleted);
      }

      return task;
    }).toList();

    notifyListeners();
  }
}
