# NusaKampus - PPM Sesi 07

Aplikasi informasi kampus berbasis Flutter dengan MVVM dan Layered Architecture.

## Identitas Mahasiswa

| Keterangan | Informasi |
|---|---|
| Nama | Dimas Budi Santoso |
| NIM | 20240040002 |
| Program Studi | Teknik Informatika |
| Universitas | Universitas Nusa Putra |
| Mata Kuliah | Pemrograman Perangkat Mobile |
| Praktikum | Sesi 07 |

## Fitur Aplikasi

- Beranda dengan ringkasan jadwal kuliah dan tugas.
- Jadwal kuliah dengan filter Senin hingga Jumat.
- Pengelolaan tugas menggunakan CheckboxListTile.
- Sinkronisasi jumlah tugas pada Beranda dan badge navigasi.
- Halaman pengumuman kampus.
- Loading state dan error handling.
- Dukungan tema terang dan gelap mengikuti sistem.

## Arsitektur Aplikasi

Aplikasi menerapkan MVVM dan Layered Architecture:

- View: menampilkan antarmuka pengguna.
- ViewModel: mengelola state dan logika tampilan.
- Repository: mengelola sumber data aplikasi.
- Service: menyediakan simulasi data asynchronous.

## Struktur Folder

```text
lib/
├── main.dart
├── app.dart
├── config/
│   └── dependencies.dart
├── domain/
│   └── models/
│       ├── course.dart
│       ├── task.dart
│       └── announcement.dart
├── data/
│   ├── services/
│   └── repositories/
└── ui/
    ├── core/
    ├── shell/
    ├── home/
    ├── schedule/
    ├── tasks/
    └── announcements/

test/
└── announcements_view_model_test.dart
```

## Teknologi

- Flutter
- Dart
- Provider
- ChangeNotifier
- ListenableBuilder
- MultiProvider
- Material Design 3
- Dependency Injection

## Screenshot Aplikasi

### 1. Beranda Sebelum Tugas Dicentang

<img src="screenshots/01_beranda_sebelum.png" width="300">

### 2. Halaman Jadwal

<img src="screenshots/02_jadwal.png" width="300">

### 3. Tugas Sebelum Dicentang

<img src="screenshots/03_tugas_sebelum.png" width="300">

### 4. Tugas Setelah Dicentang

<img src="screenshots/04_tugas_sesudah.png" width="300">

### 5. Beranda Setelah Tugas Dicentang

<img src="screenshots/05_beranda_sesudah.png" width="300">

### 6. Halaman Pengumuman

<img src="screenshots/06_pengumuman.png" width="300">

## Pengujian Aplikasi

Unit test dilakukan pada AnnouncementsViewModel untuk menguji keberhasilan pemuatan data dan penanganan error.

### Flutter Test

![Flutter Test](screenshots/07_flutter_test.png)

### Flutter Analyze

![Flutter Analyze](screenshots/08_flutter_analyze.png)

## Cara Menjalankan

```bash
git clone https://github.com/Peksi6/PPM-Sesi07-NusaKampus.git
cd PPM-Sesi07-NusaKampus
flutter pub get
flutter run
```

## Cara Melakukan Pengujian

```bash
flutter analyze
flutter test
```

## Hasil Pengujian

- Flutter Analyze: No issues found.
- Flutter Test: 2 tests passed.
- Build APK: Success.
- Instalasi Android Emulator: Success.

## Kesimpulan

NusaKampus menerapkan pemisahan tanggung jawab antara View, ViewModel, Repository, dan Service sehingga kode lebih terstruktur, mudah dikembangkan, dan mudah diuji.

Data aplikasi menggunakan simulasi asynchronous melalui CampusService tanpa database atau API eksternal.
