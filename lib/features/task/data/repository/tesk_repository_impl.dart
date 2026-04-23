import 'package:sql_clean_architecture/core/model/either.dart';
import 'package:sql_clean_architecture/core/model/failure.dart';
import 'package:sql_clean_architecture/features/task/data/datasource/local_tasks_datasource.dart';
import 'package:sql_clean_architecture/features/task/data/model/task_model.dart';
import 'package:sql_clean_architecture/features/task/domain/entity/task.dart';
import 'package:sql_clean_architecture/features/task/domain/repository/tesks_repository.dart';

class TeskRepositoryImpl implements TesksRepository {
  final LocalTasksDataSource localTasksDataSource;
  TeskRepositoryImpl({required this.localTasksDataSource});

  @override
  Future<Either<Failure, void>> createTask(Task task) async {
    try {
      await localTasksDataSource.createTask(TaskModel.fromEntity(task));

      return Right(null);
    } catch (e) {
      return Left(
        DatabaseFailure(errorMessage: "Error of create task: ${e.toString()}"),
      );
    }
  }

  @override
  Future<Either<Failure, void>> updateTask(Task task) async {
    try {
      await localTasksDataSource.updateTask(TaskModel.fromEntity(task));
      return Right(null);
    } catch (e) {
      return Left(
        DatabaseFailure(errorMessage: "Error of update task: ${e.toString()}"),
      );
    }
  }

  @override
  Future<Either<Failure, void>> deleteTask(int id) async {
    try {
      await localTasksDataSource.deleteTask(id);
      return Right(null);
    } catch (e) {
      return Left(
        DatabaseFailure(errorMessage: "Error of delete task: ${e.toString()}"),
      );
    }
  }

  @override
  Future<Either<Failure, List<Task>>> getTasks() async {
    try {
      final tasks = await localTasksDataSource.getTasks();
      return Right(tasks);
    } catch (e) {
      return Left(
        DatabaseFailure(errorMessage: "Error of get tasks: ${e.toString()}"),
      );
    }
  }

  @override
  Future<Either<Failure, Task>> getTaskById(int id) async {
    try {
      final task = await localTasksDataSource.getTaskById(id);
      return Right(task);
    } catch (e) {
      return Left(
        DatabaseFailure(
          errorMessage: "Error of get task by id: ${e.toString()}",
        ),
      );
    }
  }
}
