import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'home_view_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.read<HomeViewModel>();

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
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF166534),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Halo, Dimas!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Selamat datang di NusaKampus',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _summaryCard(
                    context,
                    Icons.calendar_today,
                    '${vm.todayCourses.length}',
                    'Kelas hari ini',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _summaryCard(
                    context,
                    Icons.assignment,
                    '${vm.pendingTasks.length}',
                    'Tugas aktif',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'Jadwal Hari Ini - ${vm.today}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            if (vm.todayCourses.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Tidak ada jadwal kuliah hari ini.'),
                ),
              ),
            ...vm.todayCourses.map(
              (course) => Card(
                child: ListTile(
                  leading: const Icon(Icons.school),
                  title: Text(course.name),
                  subtitle: Text('${course.time}\n${course.room}'),
                  isThreeLine: true,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Tugas Belum Selesai',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            if (vm.pendingTasks.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Semua tugas telah selesai!'),
                ),
              ),
            ...vm.pendingTasks.map(
              (task) => Card(
                child: ListTile(
                  leading: const Icon(Icons.assignment_outlined),
                  title: Text(task.title),
                  subtitle: Text(task.deadline),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _summaryCard(
    BuildContext context,
    IconData icon,
    String value,
    String label,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: colors.onPrimaryContainer),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: colors.onPrimaryContainer,
            ),
          ),
          Text(label, style: TextStyle(color: colors.onPrimaryContainer)),
        ],
      ),
    );
  }
}
