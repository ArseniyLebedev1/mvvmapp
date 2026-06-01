import 'package:flutter/material.dart';

import '../features/tasks/presentation/tasks_screen.dart';

class MvvmApp extends StatelessWidget {
  const MvvmApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MVVM Tasks',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1D6972),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F8FA),
        useMaterial3: true,
      ),
      home: const TasksScreen(),
    );
  }
}
