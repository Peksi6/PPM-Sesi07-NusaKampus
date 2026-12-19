import '../../domain/models/announcement.dart';
import '../services/campus_service.dart';

class AnnouncementRepository {
  final CampusService service;

  AnnouncementRepository(this.service);

  Future<List<Announcement>> getAnnouncements() {
    return service.fetchAnnouncements();
  }
}
