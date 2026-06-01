import '../domain/entities/task.dart';

enum TasksStatus { loading, content, failure }

class TasksViewState {
  const TasksViewState({
    required this.status,
    required this.tasks,
    this.message,
  });

  const TasksViewState.loading()
    : status = TasksStatus.loading,
      tasks = const [],
      message = null;

  const TasksViewState.content(this.tasks)
    : status = TasksStatus.content,
      message = null;

  const TasksViewState.failure(this.message)
    : status = TasksStatus.failure,
      tasks = const [];

  final TasksStatus status;
  final List<Task> tasks;
  final String? message;

  int get completedCount => tasks.where((task) => task.isDone).length;
}
