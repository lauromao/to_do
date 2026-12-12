import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';

import '../models/task.dart';
import 'task_controller.dart';

/// Formulário de Nova/Editar tarefa. Se a rota receber uma Task em
/// arguments, entra em modo edição.
class TaskFormController extends GetxController {
  final _tasks = Get.find<TaskController>();

  final formKey = GlobalKey<FormState>();
  final titleCtrl = TextEditingController();
  final descCtrl = TextEditingController();

  final category = TaskController.defaultCategory.obs;
  final dueDate = Rxn<DateTime>();

  Task? editing;
  bool get isEditing => editing != null;
  List<String> get categories => _tasks.categories;

  @override
  void onInit() {
    super.onInit();
    final arg = Get.arguments;
    if (arg is Task) {
      editing = arg;
      titleCtrl.text = arg.title;
      descCtrl.text = arg.description;
      dueDate.value = arg.dueDate;
      if (_tasks.categories.contains(arg.category)) {
        category.value = arg.category;
      }
    }
  }

  Future<void> pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: dueDate.value ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) dueDate.value = picked;
  }

  void save() {
    if (!formKey.currentState!.validate()) return;

    final title = titleCtrl.text.trim();
    final desc = descCtrl.text.trim();

    if (editing != null) {
      _tasks.updateTask(editing!.copyWith(
        title: title,
        description: desc,
        category: category.value,
        dueDate: dueDate.value,
        clearDueDate: dueDate.value == null,
      ));
    } else {
      _tasks.add(Task(
        id: const Uuid().v4(),
        title: title,
        description: desc,
        category: category.value,
        dueDate: dueDate.value,
      ));
    }
    Get.back();
  }

  void delete() {
    if (editing == null) return;
    _tasks.remove(editing!.id);
    Get.back();
  }

  @override
  void onClose() {
    titleCtrl.dispose();
    descCtrl.dispose();
    super.onClose();
  }
}
