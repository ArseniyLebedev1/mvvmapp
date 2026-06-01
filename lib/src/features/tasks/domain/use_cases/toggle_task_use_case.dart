import '../entities/task.dart';
import '../repositories/task_repository.dart';

class ToggleTaskUseCase {
  const ToggleTaskUseCase(this._repository);

  final TaskRepository _repository;

  Future<Task> call(int id) {
    return _repository.toggleTask(id);
  }
}
