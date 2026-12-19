import '../../data/repositories/schedule_repository.dart';
import '../../data/repositories/task_repository.dart';
import '../../domain/models/course.dart';
import '../../domain/models/task.dart';
import '../core/base_view_model.dart';

class HomeViewModel extends BaseViewModel {
  final ScheduleRepository scheduleRepository;
  final TaskRepository taskRepository;

  HomeViewModel(this.scheduleRepository, this.taskRepository) {
    taskRepository.addListener(_onTasksChanged);
  }

  List<Course> _courses = [];

  String get today {
    const days = [
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
      'Minggu',
    ];

    return days[DateTime.now().weekday - 1];
  }

  List<Course> get todayCourses =>
      _courses.where((course) => course.day == today).toList();

  List<Task> get pendingTasks => taskRepository.pendingTasks;

  void _onTasksChanged() {
    notifyListeners();
  }

  @override
  Future<void> load() async {
    await runLoading(() async {
      _courses = await scheduleRepository.getCourses();
      await taskRepository.load();
    });
  }

  @override
  void dispose() {
    taskRepository.removeListener(_onTasksChanged);
    super.dispose();
  }
}
