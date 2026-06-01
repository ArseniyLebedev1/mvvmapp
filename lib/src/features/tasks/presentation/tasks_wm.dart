import 'package:elementary/elementary.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../data/in_memory_task_repository.dart';
import '../domain/use_cases/get_tasks_use_case.dart';
import '../domain/use_cases/toggle_task_use_case.dart';
import 'tasks_model.dart';
import 'tasks_screen.dart';
import 'tasks_view_state.dart';

TasksWidgetModel tasksWidgetModelFactory(BuildContext context) {
  final repository = InMemoryTaskRepository();
  final model = TasksModel(
    getTasksUseCase: GetTasksUseCase(repository),
    toggleTaskUseCase: ToggleTaskUseCase(repository),
  );

  return TasksWidgetModel(model);
}

abstract interface class ITasksWidgetModel implements IWidgetModel {
  ValueListenable<TasksViewState> get state;

  String get progressText;

  Future<void> reload();

  Future<void> toggleTask(int id);
}

class TasksWidgetModel extends WidgetModel<TasksScreen, TasksModel>
    implements ITasksWidgetModel {
  TasksWidgetModel(super.model);

  final ValueNotifier<TasksViewState> _state = ValueNotifier<TasksViewState>(
    const TasksViewState.loading(),
  );

  @override
  ValueListenable<TasksViewState> get state => _state;

  @override
  String get progressText {
    final currentState = _state.value;
    if (currentState.tasks.isEmpty) {
      return 'Нет активных задач';
    }

    return 'Готово ${currentState.completedCount} из '
        '${currentState.tasks.length}';
  }

  @override
  void initWidgetModel() {
    super.initWidgetModel();
    reload();
  }

  @override
  Future<void> reload() async {
    _state.value = const TasksViewState.loading();
    try {
      final tasks = await model.loadTasks();
      _state.value = TasksViewState.content(tasks);
    } on Object catch (error) {
      _state.value = TasksViewState.failure(error.toString());
    }
  }

  @override
  Future<void> toggleTask(int id) async {
    try {
      await model.toggleTask(id);
      final tasks = await model.loadTasks();
      _state.value = TasksViewState.content(tasks);
    } on Object catch (error) {
      _state.value = TasksViewState.failure(error.toString());
    }
  }

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }
}
