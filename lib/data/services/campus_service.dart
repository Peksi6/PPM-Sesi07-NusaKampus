import '../../domain/models/course.dart';
import '../../domain/models/task.dart';
import '../../domain/models/announcement.dart';

class CampusService {
  Future<List<Course>> fetchCourses() async {
    await Future.delayed(const Duration(seconds: 1));

    final data = [
      {
        'id': '1',
        'name': 'Pemrograman Mobile',
        'day': 'Senin',
        'time': '08.00 - 10.00',
        'room': 'Lab Komputer',
      },
      {
        'id': '2',
        'name': 'Sistem Informasi Geografis',
        'day': 'Senin',
        'time': '10.00 - 12.00',
        'room': 'Ruang 302',
      },
      {
        'id': '3',
        'name': 'Metodologi Penelitian',
        'day': 'Selasa',
        'time': '08.00 - 10.00',
        'room': 'Ruang 201',
      },
      {
        'id': '4',
        'name': 'Manajemen Proyek TI',
        'day': 'Rabu',
        'time': '10.00 - 12.00',
        'room': 'Ruang 301',
      },
      {
        'id': '5',
        'name': 'Pengolahan Citra Digital',
        'day': 'Kamis',
        'time': '08.00 - 10.00',
        'room': 'Lab Komputer',
      },
      {
        'id': '6',
        'name': 'Hukum Siber',
        'day': 'Jumat',
        'time': '13.00 - 15.00',
        'room': 'Ruang 202',
      },
    ];

    return data.map(Course.fromJson).toList();
  }

  Future<List<Task>> fetchTasks() async {
    await Future.delayed(const Duration(seconds: 1));

    final data = [
      {
        'id': '1',
        'title': 'Praktikum Flutter Sesi 07',
        'course': 'Pemrograman Mobile',
        'deadline': '22 Desember 2026',
        'isCompleted': false,
      },
      {
        'id': '2',
        'title': 'Pembuatan Peta QGIS',
        'course': 'Sistem Informasi Geografis',
        'deadline': '23 Desember 2026',
        'isCompleted': false,
      },
      {
        'id': '3',
        'title': 'Proposal Penelitian',
        'course': 'Metodologi Penelitian',
        'deadline': '24 Desember 2026',
        'isCompleted': false,
      },
    ];

    return data.map(Task.fromJson).toList();
  }

  Future<List<Announcement>> fetchAnnouncements() async {
    await Future.delayed(const Duration(seconds: 1));

    final data = [
      {
        'id': '1',
        'title': 'Seminar Teknologi Informasi',
        'description':
            'Mahasiswa Informatika diundang mengikuti seminar teknologi.',
        'date': '21 Desember 2026',
      },
      {
        'id': '2',
        'title': 'Pengumpulan Tugas Praktikum',
        'description': 'Pastikan tugas Flutter telah diunggah ke GitHub.',
        'date': '22 Desember 2026',
      },
      {
        'id': '3',
        'title': 'Persiapan Ujian Akhir Semester',
        'description': 'Mahasiswa diharapkan mempersiapkan materi perkuliahan.',
        'date': '23 Desember 2026',
      },
    ];

    return data.map(Announcement.fromJson).toList();
  }
}
