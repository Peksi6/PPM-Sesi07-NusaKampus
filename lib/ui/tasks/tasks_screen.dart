import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../domain/models/task.dart';
import 'tasks_view_model.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.read<TasksViewModel>();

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
            Card(
              color: Theme.of(context).colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    const Icon(Icons.assignment),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        '${vm.pendingCount} tugas belum selesai',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Belum Selesai',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            if (vm.pendingTasks.isEmpty)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text('Semua tugas telah selesai!'),
              ),
            ...vm.pendingTasks.map((task) => _taskCard(task, vm)),
            const SizedBox(height: 24),
            Text('Selesai', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            if (vm.completedTasks.isEmpty)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text('Belum ada tugas yang selesai.'),
              ),
            ...vm.completedTasks.map((task) => _taskCard(task, vm)),
          ],
        );
      },
    );
  }

  Widget _taskCard(Task task, TasksViewModel vm) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: CheckboxListTile(
        controlAffinity: ListTileControlAffinity.leading,
        value: task.isCompleted,
        onChanged: (_) {
          vm.toggleTask(task.id);
        },
        title: Text(
          task.title,
          style: TextStyle(
            decoration: task.isCompleted
                ? TextDecoration.lineThrough
                : TextDecoration.none,
          ),
        ),
        subtitle: Text('${task.course}\nDeadline: ${task.deadline}'),
        isThreeLine: true,
      ),
    );
  }
}
