import 'package:elementary/elementary.dart';

import '../domain/entities/task.dart';
import '../domain/use_cases/get_tasks_use_case.dart';
import '../domain/use_cases/toggle_task_use_case.dart';

class TasksModel extends ElementaryModel {
  TasksModel({
    required GetTasksUseCase getTasksUseCase,
    required ToggleTaskUseCase toggleTaskUseCase,
  }) : _getTasksUseCase = getTasksUseCase,
       _toggleTaskUseCase = toggleTaskUseCase;

  final GetTasksUseCase _getTasksUseCase;
  final ToggleTaskUseCase _toggleTaskUseCase;

  Future<List<Task>> loadTasks() async {
    try {
      return await _getTasksUseCase();
    } on Object catch (error, stackTrace) {
      handleError(error, stackTrace: stackTrace);
      rethrow;
    }
  }

  Future<Task> toggleTask(int id) async {
    try {
      return await _toggleTaskUseCase(id);
    } on Object catch (error, stackTrace) {
      handleError(error, stackTrace: stackTrace);
      rethrow;
    }
  }
}
