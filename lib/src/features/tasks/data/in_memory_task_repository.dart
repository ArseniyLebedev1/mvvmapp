import '../domain/entities/task.dart';
import '../domain/repositories/task_repository.dart';

class InMemoryTaskRepository implements TaskRepository {
  final List<Task> _tasks = List<Task>.of(const [
    Task(
      id: 1,
      title: 'Разделить проект на слои',
      description: 'Domain, data и presentation не зависят от деталей UI.',
      isDone: true,
    ),
    Task(
      id: 2,
      title: 'Подключить Elementary',
      description: 'Экран строится через ElementaryWidget и WidgetModel.',
      isDone: false,
    ),
    Task(
      id: 3,
      title: 'Покрыть сценарий тестом',
      description: 'Проверить загрузку и переключение задачи.',
      isDone: false,
    ),
  ]);

  @override
  Future<List<Task>> fetchTasks() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return List<Task>.unmodifiable(_tasks);
  }

  @override
  Future<Task> toggleTask(int id) async {
    await Future<void>.delayed(const Duration(milliseconds: 120));
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index == -1) {
      throw StateError('Task with id $id was not found');
    }

    final updatedTask = _tasks[index].copyWith(isDone: !_tasks[index].isDone);
    _tasks[index] = updatedTask;
    return updatedTask;
  }
}
