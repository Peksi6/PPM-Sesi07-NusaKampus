import '../../data/repositories/task_repository.dart';
import '../../domain/models/task.dart';
import '../core/base_view_model.dart';

class TasksViewModel extends BaseViewModel {
  final TaskRepository repository;

  TasksViewModel(this.repository) {
    repository.addListener(_onTasksChanged);
  }

  List<Task> get pendingTasks => repository.pendingTasks;

  List<Task> get completedTasks => repository.completedTasks;

  int get pendingCount => repository.pendingCount;

  void _onTasksChanged() {
    notifyListeners();
  }

  void toggleTask(String id) {
    repository.toggleTask(id);
  }

  @override
  Future<void> load() async {
    await runLoading(() async {
      await repository.load();
    });
  }

  @override
  void dispose() {
    repository.removeListener(_onTasksChanged);
    super.dispose();
  }
}
