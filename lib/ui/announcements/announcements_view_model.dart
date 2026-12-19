import '../../data/repositories/announcement_repository.dart';
import '../../domain/models/announcement.dart';
import '../core/base_view_model.dart';

class AnnouncementsViewModel extends BaseViewModel {
  final AnnouncementRepository repository;

  AnnouncementsViewModel(this.repository);

  List<Announcement> announcements = [];

  @override
  Future<void> load() async {
    await runLoading(() async {
      announcements = await repository.getAnnouncements();
    });
  }
}
