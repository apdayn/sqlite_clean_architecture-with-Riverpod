import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sql_clean_architecture/features/task/presentation/providers/task_provider.dart';
import 'package:sql_clean_architecture/features/task/presentation/widgets/create_task_dialog.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksState = ref.watch(taskProvider);

    return Scaffold(
      body: tasksState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(child: Text(error.toString())),
        data: (tasks) {
          if (tasks.isEmpty) {
            return const Center(child: Text("No tasks found"));
          }
          return ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(tasks[index].title),
                subtitle: Text(tasks[index].description),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => const CreateTaskDialog(),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
