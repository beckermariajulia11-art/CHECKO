import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../features/startup/presentation/splash_page.dart';
import '../features/tasks/data/task_repository.dart';
import '../features/tasks/presentation/task_controller.dart';
import '../core/theme/app_theme.dart';

class CheckoApp extends StatelessWidget {
  const CheckoApp({super.key});
  @override Widget build(BuildContext context) => ChangeNotifierProvider(
        create: (_) => TaskController(TaskRepository())..load(),
        child: MaterialApp(
          title: 'Checko', debugShowCheckedModeBanner: false,
          theme: AppTheme.light, darkTheme: AppTheme.dark, themeMode: ThemeMode.system,
          home: const SplashPage(),
        ),
      );
}
