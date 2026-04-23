import 'package:sql_clean_architecture/features/task/domain/repository/tesks_repository.dart';

import 'package:sql_clean_architecture/core/model/either.dart';
import 'package:sql_clean_architecture/core/model/failure.dart';
import 'package:sql_clean_architecture/features/task/domain/entity/task.dart';

class GetTasksUseCase {
  final TesksRepository repositort;
  GetTasksUseCase({required this.repositort});

  Future<Either<Failure, List<Task>>> call() async {
    return await repositort.getTasks();
  }
}
