import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sql_clean_architecture/core/model/either.dart';
import 'package:sql_clean_architecture/core/model/failure.dart';
import 'package:sql_clean_architecture/features/task/domain/entity/task.dart';
import 'package:sql_clean_architecture/features/task/domain/repository/tesks_repository.dart';
import 'package:sql_clean_architecture/features/task/domain/usecase/create_task_use_case.dart';
import 'package:sql_clean_architecture/features/task/domain/usecase/delete_task_use_case.dart';
import 'package:sql_clean_architecture/features/task/domain/usecase/get_tasks_use_case.dart';
import 'package:sql_clean_architecture/features/task/domain/usecase/update_task_use_case.dart';
import 'package:sql_clean_architecture/main.dart';
import 'package:sql_clean_architecture/core/di/providers.dart';

void main() {
  testWidgets('shows empty tasks state', (WidgetTester tester) async {
    final repository = _FakeTasksRepository();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          getTasksUseCaseProvider.overrideWithValue(
            GetTasksUseCase(repositort: repository),
          ),
          createTaskUseCaseProvider.overrideWithValue(
            CreateTaskUseCase(repositort: repository),
          ),
          updateTaskUseCaseProvider.overrideWithValue(
            UpdateTaskUseCase(repositort: repository),
          ),
          deleteTaskUseCaseProvider.overrideWithValue(
            DeleteTaskUseCase(repositort: repository),
          ),
        ],
        child: const MyApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('No tasks found'), findsOneWidget);
  });
}

class _FakeTasksRepository implements TesksRepository {
  @override
  Future<Either<Failure, void>> createTask(Task task) async => Right(null);

  @override
  Future<Either<Failure, void>> deleteTask(int id) async => Right(null);

  @override
  Future<Either<Failure, Task>> getTaskById(int id) async {
    return Left(DatabaseFailure(errorMessage: 'Not implemented in test'));
  }

  @override
  Future<Either<Failure, List<Task>>> getTasks() async => Right([]);

  @override
  Future<Either<Failure, void>> updateTask(Task task) async => Right(null);
}
