import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/shell_controller.dart';
import 'categories_screen.dart';
import 'completed_screen.dart';
import 'home_screen.dart';
import 'settings_screen.dart';

/// Estrutura principal: 4 abas com barra de navegação inferior.
class ShellScreen extends GetView<ShellController> {
  const ShellScreen({super.key});

  static const _pages = <Widget>[
    HomeScreen(),
    CompletedScreen(),
    CategoriesScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => IndexedStack(
            index: controller.index.value,
            children: _pages,
          )),
      bottomNavigationBar: Obx(() => NavigationBar(
            selectedIndex: controller.index.value,
            onDestinationSelected: controller.changeTab,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Início',
              ),
              NavigationDestination(
                icon: Icon(Icons.check_circle_outline),
                selectedIcon: Icon(Icons.check_circle),
                label: 'Concluídas',
              ),
              NavigationDestination(
                icon: Icon(Icons.label_outline),
                selectedIcon: Icon(Icons.label),
                label: 'Categorias',
              ),
              NavigationDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings),
                label: 'Ajustes',
              ),
            ],
          )),
    );
  }
}
