import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../controllers/settings_controller.dart';
import '../controllers/task_controller.dart';

class SettingsScreen extends GetView<SettingsController> {
  const SettingsScreen({super.key});

  void _confirmLogout() {
    Get.dialog(
      AlertDialog(
        title: const Text('Sair'),
        content: const Text('Deseja sair da sua conta?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () {
              Get.back(); // fecha o diálogo
              Get.find<AuthController>().logout();
            },
            child: const Text('Sair'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    final tasks = Get.find<TaskController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Configurações')),
      body: ListView(
        children: [
          Obx(() => ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text(auth.userEmail.value),
                subtitle: const Text('Conectado'),
              )),
          const Divider(),
          Obx(() => SwitchListTile(
                secondary: const Icon(Icons.dark_mode_outlined),
                title: const Text('Tema escuro'),
                value: controller.isDark.value,
                onChanged: controller.setDark,
              )),
          Obx(() => ListTile(
                leading: const Icon(Icons.delete_sweep_outlined),
                title: const Text('Limpar concluídas'),
                subtitle: Text('${tasks.completedCount} tarefa(s) concluída(s)'),
                onTap: () {
                  tasks.clearCompleted();
                  Get.snackbar(
                    'Pronto',
                    'Tarefas concluídas removidas.',
                    snackPosition: SnackPosition.BOTTOM,
                  );
                },
              )),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Sair'),
            onTap: _confirmLogout,
          ),
        ],
      ),
    );
  }
}
