import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sql_clean_architecture/core/di/providers.dart';
import 'package:sql_clean_architecture/features/task/domain/entity/task.dart';

final singleTaskProvider = FutureProvider.family<Task, int>((ref, id) async {
  final result = await ref.read(getTaskByIdUseCaseProvider).call(id);
  return result.fold(
    (left) => throw SingleTaskFailureException(left.errorMessage),
    (right) => right,
  );
});

class SingleTaskFailureException implements Exception {
  final String message;

  const SingleTaskFailureException(this.message);

  @override
  String toString() => message;
}
