import '../entities/task.dart';

abstract interface class TaskRepository {
  Future<List<Task>> fetchTasks();

  Future<Task> toggleTask(int id);
}
