import 'package:elementary/elementary.dart';
import 'package:flutter/material.dart';

import '../domain/entities/task.dart';
import 'tasks_view_state.dart';
import 'tasks_wm.dart';

class TasksScreen extends ElementaryWidget<ITasksWidgetModel> {
  const TasksScreen({
    super.key,
    WidgetModelFactory wmFactory = tasksWidgetModelFactory,
  }) : super(wmFactory);

  @override
  Widget build(ITasksWidgetModel wm) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MVVM Tasks'),
        actions: [
          IconButton(
            tooltip: 'Обновить',
            onPressed: wm.reload,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: ValueListenableBuilder<TasksViewState>(
        valueListenable: wm.state,
        builder: (context, state, _) {
          return switch (state.status) {
            TasksStatus.loading => const _LoadingView(),
            TasksStatus.failure => _FailureView(
              message: state.message ?? 'Не удалось загрузить задачи',
              onRetry: wm.reload,
            ),
            TasksStatus.content => _TasksContent(
              state: state,
              progressText: wm.progressText,
              onToggle: wm.toggleTask,
            ),
          };
        },
      ),
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}

class _FailureView extends StatelessWidget {
  const _FailureView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: 48,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Повторить'),
            ),
          ],
        ),
      ),
    );
  }
}

class _TasksContent extends StatelessWidget {
  const _TasksContent({
    required this.state,
    required this.progressText,
    required this.onToggle,
  });

  final TasksViewState state;
  final String progressText;
  final ValueChanged<int> onToggle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        Text(
          'Чистая архитектура + Elementary MVVM',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: state.tasks.isEmpty
              ? 0
              : state.completedCount / state.tasks.length,
          minHeight: 8,
          borderRadius: BorderRadius.circular(8),
        ),
        const SizedBox(height: 8),
        Text(
          progressText,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 16),
        for (final task in state.tasks) ...[
          _TaskTile(task: task, onToggle: onToggle),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _TaskTile extends StatelessWidget {
  const _TaskTile({required this.task, required this.onToggle});

  final Task task;
  final ValueChanged<int> onToggle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: CheckboxListTile(
        key: ValueKey('task-${task.id}'),
        value: task.isDone,
        onChanged: (_) => onToggle(task.id),
        title: Text(
          task.title,
          style: TextStyle(
            decoration: task.isDone ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(task.description),
        secondary: CircleAvatar(
          backgroundColor: task.isDone
              ? colorScheme.primary
              : colorScheme.surfaceContainer,
          foregroundColor: task.isDone
              ? colorScheme.onPrimary
              : colorScheme.onSurface,
          child: Icon(task.isDone ? Icons.check : Icons.pending_outlined),
        ),
        controlAffinity: ListTileControlAffinity.trailing,
      ),
    );
  }
}
