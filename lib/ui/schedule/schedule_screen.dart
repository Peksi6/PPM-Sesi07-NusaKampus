import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'schedule_view_model.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.read<ScheduleViewModel>();

    return ListenableBuilder(
      listenable: vm,
      builder: (context, child) {
        if (vm.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (vm.error != null) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(vm.error!),
                ElevatedButton(
                  onPressed: vm.load,
                  child: const Text('Coba Lagi'),
                ),
              ],
            ),
          );
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Pilih Hari Kuliah',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SegmentedButton<String>(
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(value: 'Senin', label: Text('Sen')),
                  ButtonSegment(value: 'Selasa', label: Text('Sel')),
                  ButtonSegment(value: 'Rabu', label: Text('Rab')),
                  ButtonSegment(value: 'Kamis', label: Text('Kam')),
                  ButtonSegment(value: 'Jumat', label: Text('Jum')),
                ],
                selected: {vm.selectedDay},
                onSelectionChanged: (value) {
                  vm.selectDay(value.first);
                },
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Jadwal ${vm.selectedDay}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            if (vm.filteredCourses.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text('Tidak ada jadwal kuliah.'),
                ),
              ),
            ...vm.filteredCourses.map(
              (course) => Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.menu_book),
                      const SizedBox(height: 12),
                      Text(
                        course.name,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Icon(Icons.access_time, size: 18),
                          const SizedBox(width: 8),
                          Text(course.time),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.location_on, size: 18),
                          const SizedBox(width: 8),
                          Expanded(child: Text(course.room)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
