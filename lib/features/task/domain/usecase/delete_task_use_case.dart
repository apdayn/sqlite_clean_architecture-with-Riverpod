import 'package:sql_clean_architecture/features/task/domain/repository/tesks_repository.dart';

import 'package:sql_clean_architecture/core/model/either.dart';
import 'package:sql_clean_architecture/core/model/failure.dart';

class DeleteTaskUseCase {
  final TesksRepository repositort;
  DeleteTaskUseCase({required this.repositort});

  Future<Either<Failure, void>> call(int id) async {
    return await repositort.deleteTask(id);
  }
}
