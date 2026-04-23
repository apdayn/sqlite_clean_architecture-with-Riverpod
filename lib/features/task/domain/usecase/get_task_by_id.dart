import 'package:sql_clean_architecture/features/task/domain/repository/tesks_repository.dart';

import 'package:sql_clean_architecture/core/model/either.dart';
import 'package:sql_clean_architecture/core/model/failure.dart';
import 'package:sql_clean_architecture/features/task/domain/entity/task.dart';

class GetTaskByIdUseCase {
  final TesksRepository repositort;
  GetTaskByIdUseCase({required this.repositort});

  Future<Either<Failure, Task>> call(int id) async {
    return await repositort.getTaskById(id);
  }
}
