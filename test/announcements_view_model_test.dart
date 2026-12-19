import 'package:flutter_test/flutter_test.dart';

import 'package:nusa_kampus/data/services/campus_service.dart';
import 'package:nusa_kampus/data/repositories/announcement_repository.dart';
import 'package:nusa_kampus/domain/models/announcement.dart';
import 'package:nusa_kampus/ui/announcements/announcements_view_model.dart';

class FakeCampusService extends CampusService {
  @override
  Future<List<Announcement>> fetchAnnouncements() async {
    return const [
      Announcement(
        id: '1',
        title: 'Seminar Teknologi',
        description: 'Pengumuman untuk pengujian.',
        date: '21 Desember 2026',
      ),
    ];
  }
}

class ErrorCampusService extends CampusService {
  @override
  Future<List<Announcement>> fetchAnnouncements() async {
    throw Exception('Server gagal');
  }
}

void main() {
  test('Berhasil memuat data pengumuman', () async {
    final repository = AnnouncementRepository(FakeCampusService());

    final vm = AnnouncementsViewModel(repository);
    addTearDown(vm.dispose);

    final future = vm.load();

    expect(vm.isLoading, isTrue);

    await future;

    expect(vm.isLoading, isFalse);
    expect(vm.error, isNull);
    expect(vm.announcements.length, 1);
    expect(vm.announcements.first.title, 'Seminar Teknologi');
  });

  test('Menangani error pengambilan pengumuman', () async {
    final repository = AnnouncementRepository(ErrorCampusService());

    final vm = AnnouncementsViewModel(repository);
    addTearDown(vm.dispose);

    await vm.load();

    expect(vm.isLoading, isFalse);
    expect(vm.error, contains('Server gagal'));
    expect(vm.announcements, isEmpty);
  });
}
