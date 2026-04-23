import 'package:sql_clean_architecture/core/model/either.dart';
import 'package:sql_clean_architecture/core/model/failure.dart';
import 'package:sql_clean_architecture/features/task/domain/entity/task.dart';

abstract class TesksRepository {
  Future<Either<Failure, List<Task>>> getTasks();
  Future<Either<Failure, Task>> getTaskById(int id);
  Future<Either<Failure, void>> createTask(Task task);
  Future<Either<Failure, void>> updateTask(Task task);
  Future<Either<Failure, void>> deleteTask(int id);
}
