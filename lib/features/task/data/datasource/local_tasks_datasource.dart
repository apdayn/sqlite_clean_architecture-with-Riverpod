import 'package:sqflite/sqflite.dart';
import 'package:sql_clean_architecture/features/task/data/model/task_model.dart';

abstract class LocalTasksDataSource {
  Future<void> createTask(TaskModel task);
  Future<void> updateTask(TaskModel task);
  Future<void> deleteTask(int id);
  Future<List<TaskModel>> getTasks();
  Future<TaskModel> getTaskById(int id);
}

class LocalTasksDataSourceImpl implements LocalTasksDataSource {
  final Database database;
  LocalTasksDataSourceImpl({required this.database});

  @override
  Future<void> createTask(TaskModel task) async {
    await database.insert('tasks', task.toMap());
  }

  @override
  Future<void> updateTask(TaskModel task) async {
    await database.update(
      'tasks',
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  @override
  Future<void> deleteTask(int id) async {
    await database.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<List<TaskModel>> getTasks() async {
    final List<Map<String, dynamic>> maps = await database.query('tasks');
    return maps.map((e) => TaskModel.fromMap(e)).toList();

    // List.generate(maps.length, (i) {
    //   return TaskModel.fromMap(maps[i]);
    // });
  }

  @override
  Future<TaskModel> getTaskById(int id) async {
    final List<Map<String, dynamic>> maps = await database.query(
      'tasks',
      where: 'id = ?',
      whereArgs: [id],
    );
    return TaskModel.fromMap(maps.first);
  }
}
