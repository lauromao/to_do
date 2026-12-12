import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/task_controller.dart';
import '../routes/app_routes.dart';
import '../widgets/task_tile.dart';

class HomeScreen extends GetView<TaskController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Minhas Tarefas')),
      body: Column(
        children: [
          // Filtros: reconstroem quando 'filter' ou 'categories' mudam
          SizedBox(
            height: 56,
            child: Obx(() {
              final options = [TaskController.allFilter, ...controller.categories];
              return ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: options.map((cat) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(cat),
                      selected: controller.filter.value == cat,
                      onSelected: (_) => controller.filter.value = cat,
                    ),
                  );
                }).toList(),
              );
            }),
          ),
          // Lista: reconstrói quando 'tasks' ou 'filter' mudam
          Expanded(
            child: Obx(() {
              final tasks = controller.pending;
              if (tasks.isEmpty) {
                return const Center(child: Text('Nenhuma tarefa pendente 🎉'));
              }
              return ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (_, i) => TaskTile(task: tasks[i]),
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(Routes.form),
        child: const Icon(Icons.add),
      ),
    );
  }
}
