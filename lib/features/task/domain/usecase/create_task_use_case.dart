import 'package:sql_clean_architecture/features/task/domain/repository/tesks_repository.dart';

import 'package:sql_clean_architecture/core/model/either.dart';
import 'package:sql_clean_architecture/core/model/failure.dart';
import 'package:sql_clean_architecture/features/task/domain/entity/task.dart';

class CreateTaskUseCase {
  final TesksRepository repositort;
  CreateTaskUseCase({required this.repositort});

  Future<Either<Failure, void>> call(Task task) async {
    return await repositort.createTask(task);
  }
}
