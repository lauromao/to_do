import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/task_controller.dart';
import '../widgets/task_tile.dart';

class CompletedScreen extends GetView<TaskController> {
  const CompletedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Concluídas')),
      body: Obx(() {
        final tasks = controller.completed;
        if (tasks.isEmpty) {
          return const Center(child: Text('Nada concluído ainda'));
        }
        return ListView.builder(
          itemCount: tasks.length,
          itemBuilder: (_, i) => TaskTile(task: tasks[i]),
        );
      }),
    );
  }
}
