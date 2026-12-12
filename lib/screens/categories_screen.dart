import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/task_controller.dart';

class CategoriesScreen extends GetView<TaskController> {
  const CategoriesScreen({super.key});

  Future<void> _addCategory() async {
    final name = await Get.dialog<String>(const _NewCategoryDialog());
    if (name == null) return;
    final ok = controller.addCategory(name);
    if (!ok) {
      Get.snackbar(
        'Categoria não adicionada',
        'O nome está vazio ou já existe.',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Categorias')),
      body: Obx(() => ListView(
            children: controller.categories.map((c) {
              return ListTile(
                leading: const Icon(Icons.label_outline),
                title: Text(c),
                subtitle: Text('${controller.countByCategory(c)} tarefa(s)'),
                trailing: c == TaskController.defaultCategory
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => controller.removeCategory(c),
                      ),
              );
            }).toList(),
          )),
      floatingActionButton: FloatingActionButton(
        onPressed: _addCategory,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _NewCategoryDialog extends StatefulWidget {
  const _NewCategoryDialog();

  @override
  State<_NewCategoryDialog> createState() => _NewCategoryDialogState();
}

class _NewCategoryDialogState extends State<_NewCategoryDialog> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _submit() => Get.back(result: _ctrl.text.trim());

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Nova categoria'),
      content: TextField(
        controller: _ctrl,
        autofocus: true,
        decoration: const InputDecoration(labelText: 'Nome'),
        onSubmitted: (_) => _submit(),
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: const Text('Cancelar'),
        ),
        FilledButton(onPressed: _submit, child: const Text('Adicionar')),
      ],
    );
  }
}
