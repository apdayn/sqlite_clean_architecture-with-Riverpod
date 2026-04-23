import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sql_clean_architecture/features/task/data/datasource/local_tasks_datasource.dart';
import 'package:sql_clean_architecture/features/task/data/repository/tesk_repository_impl.dart';
import 'package:sql_clean_architecture/features/task/domain/repository/tesks_repository.dart';
import 'package:sql_clean_architecture/features/task/domain/usecase/create_task_use_case.dart';
import 'package:sql_clean_architecture/features/task/domain/usecase/delete_task_use_case.dart';
import 'package:sql_clean_architecture/features/task/domain/usecase/get_task_by_id.dart';
import 'package:sql_clean_architecture/features/task/domain/usecase/get_tasks_use_case.dart';
import 'package:sql_clean_architecture/features/task/domain/usecase/update_task_use_case.dart';

final databaseProvider = Provider<Database>((ref) {
  throw UnimplementedError(
    'Database provider must be overridden in the main.dart file',
  );
});

final localTasksDataSourceProvider = Provider<LocalTasksDataSource>((ref) {
  return LocalTasksDataSourceImpl(database: ref.watch(databaseProvider));
});

final tasksRepositoryProvider = Provider<TesksRepository>((ref) {
  return TeskRepositoryImpl(
    localTasksDataSource: ref.watch(localTasksDataSourceProvider),
  );
});

final createTaskUseCaseProvider = Provider<CreateTaskUseCase>((ref) {
  return CreateTaskUseCase(repositort: ref.watch(tasksRepositoryProvider));
});

final deleteTaskUseCaseProvider = Provider<DeleteTaskUseCase>((ref) {
  return DeleteTaskUseCase(repositort: ref.watch(tasksRepositoryProvider));
});

final getTaskByIdUseCaseProvider = Provider<GetTaskByIdUseCase>((ref) {
  return GetTaskByIdUseCase(repositort: ref.watch(tasksRepositoryProvider));
});

final getTasksUseCaseProvider = Provider<GetTasksUseCase>((ref) {
  return GetTasksUseCase(repositort: ref.watch(tasksRepositoryProvider));
});

final updateTaskUseCaseProvider = Provider<UpdateTaskUseCase>((ref) {
  return UpdateTaskUseCase(repositort: ref.watch(tasksRepositoryProvider));
});
