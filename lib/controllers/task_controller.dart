import 'package:get/get.dart';

import '../models/task.dart';

/// Estado das tarefas e categorias. Toda a regra fica aqui, não nas telas.
class TaskController extends GetxController {
  static const defaultCategory = 'Geral';
  static const allFilter = 'Todas';

  final tasks = <Task>[].obs; // RxList<Task>
  final categories =
      <String>[defaultCategory, 'Trabalho', 'Casa', 'Estudos'].obs;
  final filter = allFilter.obs; // RxString

  List<Task> get pending => tasks
      .where((t) =>
          !t.isDone &&
          (filter.value == allFilter || t.category == filter.value))
      .toList();

  List<Task> get completed => tasks.where((t) => t.isDone).toList();

  int get completedCount => completed.length;

  int countByCategory(String category) =>
      tasks.where((t) => t.category == category).length;

  void add(Task task) => tasks.add(task);

  void updateTask(Task updated) {
    final i = tasks.indexWhere((t) => t.id == updated.id);
    if (i >= 0) tasks[i] = updated; // trocar o item notifica o Obx
  }

  void toggle(String id) {
    final i = tasks.indexWhere((t) => t.id == id);
    if (i >= 0) tasks[i] = tasks[i].copyWith(isDone: !tasks[i].isDone);
  }

  void remove(String id) => tasks.removeWhere((t) => t.id == id);

  void clearCompleted() => tasks.removeWhere((t) => t.isDone);

  bool addCategory(String name) {
    final n = name.trim();
    if (n.isEmpty || categories.contains(n)) return false;
    categories.add(n);
    return true;
  }

  void removeCategory(String name) {
    if (name == defaultCategory) return;
    categories.remove(name);
    for (var i = 0; i < tasks.length; i++) {
      if (tasks[i].category == name) {
        tasks[i] = tasks[i].copyWith(category: defaultCategory);
      }
    }
    if (filter.value == name) filter.value = allFilter;
  }
}
