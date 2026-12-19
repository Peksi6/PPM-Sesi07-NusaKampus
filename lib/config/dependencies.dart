import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/services/campus_service.dart';
import '../data/repositories/schedule_repository.dart';
import '../data/repositories/task_repository.dart';
import '../data/repositories/announcement_repository.dart';

import '../ui/home/home_view_model.dart';
import '../ui/schedule/schedule_view_model.dart';
import '../ui/tasks/tasks_view_model.dart';
import '../ui/announcements/announcements_view_model.dart';

class Dependencies extends StatelessWidget {
  final Widget child;

  const Dependencies({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<CampusService>(create: (_) => CampusService()),
        Provider<ScheduleRepository>(
          create: (context) =>
              ScheduleRepository(context.read<CampusService>()),
        ),
        ChangeNotifierProvider<TaskRepository>(
          create: (context) => TaskRepository(context.read<CampusService>()),
        ),
        Provider<AnnouncementRepository>(
          create: (context) =>
              AnnouncementRepository(context.read<CampusService>()),
        ),
        ChangeNotifierProvider<HomeViewModel>(
          create: (context) => HomeViewModel(
            context.read<ScheduleRepository>(),
            context.read<TaskRepository>(),
          )..load(),
        ),
        ChangeNotifierProvider<ScheduleViewModel>(
          create: (context) =>
              ScheduleViewModel(context.read<ScheduleRepository>())..load(),
        ),
        ChangeNotifierProvider<TasksViewModel>(
          create: (context) =>
              TasksViewModel(context.read<TaskRepository>())..load(),
        ),
        ChangeNotifierProvider<AnnouncementsViewModel>(
          create: (context) =>
              AnnouncementsViewModel(context.read<AnnouncementRepository>())
                ..load(),
        ),
      ],
      child: child,
    );
  }
}
