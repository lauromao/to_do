import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/task_controller.dart';
import '../models/task.dart';
import '../routes/app_routes.dart';

/// Item de tarefa, usado na Home e nas Concluídas.
class TaskTile extends StatelessWidget {
  const TaskTile({super.key, required this.task});

  final Task task;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<TaskController>();
    final date = task.dueDateText;

    return Dismissible(
      key: ValueKey(task.id),
      direction: DismissDirection.endToStart,
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) => c.remove(task.id),
      child: ListTile(
        leading: Checkbox(
          value: task.isDone,
          onChanged: (_) => c.toggle(task.id),
        ),
        title: Text(
          task.title,
          style: TextStyle(
            decoration: task.isDone ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(date == null ? task.category : '$date · ${task.category}'),
        onTap: () => Get.toNamed(Routes.form, arguments: task),
      ),
    );
  }
}
