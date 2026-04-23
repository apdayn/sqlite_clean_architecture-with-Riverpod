import 'package:sql_clean_architecture/features/task/domain/repository/tesks_repository.dart';

import 'package:sql_clean_architecture/core/model/either.dart';
import 'package:sql_clean_architecture/core/model/failure.dart';
import 'package:sql_clean_architecture/features/task/domain/entity/task.dart';

class UpdateTaskUseCase {
  final TesksRepository repositort;
  UpdateTaskUseCase({required this.repositort});

  Future<Either<Failure, void>> call(Task task) async {
    return await repositort.updateTask(task);
  }
}
