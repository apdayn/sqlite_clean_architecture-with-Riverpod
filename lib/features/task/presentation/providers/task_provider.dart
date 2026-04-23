import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sql_clean_architecture/core/di/providers.dart';
import 'package:sql_clean_architecture/features/task/domain/entity/task.dart';

final taskProvider = AsyncNotifierProvider<TaskNotifier, List<Task>>(
  TaskNotifier.new,
);

class TaskNotifier extends AsyncNotifier<List<Task>> {
  @override
  Future<List<Task>> build() async {
    return _getTasks();
  }

  Future<List<Task>> _getTasks() async {
    final result = await ref.read(getTasksUseCaseProvider).call();
    return result.fold(
      (left) => throw TaskFailureException(left.errorMessage),
      (right) => right,
    );
  }

  Future<void> getTasks() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_getTasks);
  }

  Future<void> updateTask(Task task) async {
    state = const AsyncLoading();
    final result = await ref.read(updateTaskUseCaseProvider).call(task);
    final String? errorMessage = result.fold(
      (left) => left.errorMessage,
      (_) => null,
    );

    if (errorMessage != null) {
      state = AsyncError(
        TaskFailureException(errorMessage),
        StackTrace.current,
      );
      return;
    }

    state = await AsyncValue.guard(_getTasks);
  }

  Future<void> deleteTask(int id) async {
    state = const AsyncLoading();
    final result = await ref.read(deleteTaskUseCaseProvider).call(id);
    final String? errorMessage = result.fold(
      (left) => left.errorMessage,
      (_) => null,
    );

    if (errorMessage != null) {
      state = AsyncError(
        TaskFailureException(errorMessage),
        StackTrace.current,
      );
      return;
    }

    state = await AsyncValue.guard(_getTasks);
  }

  Future<void> createTask(Task task) async {
    state = const AsyncLoading();
    final result = await ref.read(createTaskUseCaseProvider).call(task);
    final String? errorMessage = result.fold(
      (left) => left.errorMessage,
      (_) => null,
    );

    if (errorMessage != null) {
      state = AsyncError(
        TaskFailureException(errorMessage),
        StackTrace.current,
      );
      return;
    }

    state = await AsyncValue.guard(_getTasks);
  }
}

class TaskFailureException implements Exception {
  final String message;

  const TaskFailureException(this.message);

  @override
  String toString() => message;
}
