import '../../domain/models/course.dart';
import '../services/campus_service.dart';

class ScheduleRepository {
  final CampusService service;

  ScheduleRepository(this.service);

  Future<List<Course>> getCourses() {
    return service.fetchCourses();
  }
}
