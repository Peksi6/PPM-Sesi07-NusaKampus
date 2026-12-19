import '../../data/repositories/schedule_repository.dart';
import '../../domain/models/course.dart';
import '../core/base_view_model.dart';

class ScheduleViewModel extends BaseViewModel {
  final ScheduleRepository repository;

  ScheduleViewModel(this.repository);

  List<Course> _courses = [];

  String selectedDay = 'Senin';

  List<Course> get filteredCourses =>
      _courses.where((course) => course.day == selectedDay).toList();

  void selectDay(String day) {
    selectedDay = day;
    notifyListeners();
  }

  @override
  Future<void> load() async {
    await runLoading(() async {
      _courses = await repository.getCourses();
    });
  }
}
