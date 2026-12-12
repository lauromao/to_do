import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/task_form_controller.dart';
import '../models/task.dart';

class TaskFormScreen extends GetView<TaskFormController> {
  const TaskFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(controller.isEditing ? 'Editar tarefa' : 'Nova tarefa'),
        actions: [
          if (controller.isEditing)
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: controller.delete,
            ),
        ],
      ),
      body: Form(
        key: controller.formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: controller.titleCtrl,
              decoration: const InputDecoration(
                labelText: 'Título',
                border: OutlineInputBorder(),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Informe um título' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: controller.descCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Descrição',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Obx(() => DropdownButtonFormField<String>(
                  initialValue: controller.category.value,
                  decoration: const InputDecoration(
                    labelText: 'Categoria',
                    border: OutlineInputBorder(),
                  ),
                  items: controller.categories
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) controller.category.value = v;
                  },
                )),
            const SizedBox(height: 16),
            Obx(() {
              final d = controller.dueDate.value;
              return OutlinedButton.icon(
                onPressed: () => controller.pickDate(context),
                icon: const Icon(Icons.calendar_today),
                label: Text(d == null ? 'Escolher data' : formatDate(d)),
              );
            }),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: controller.save,
              child: const Text('Salvar'),
            ),
          ],
        ),
      ),
    );
  }
}
