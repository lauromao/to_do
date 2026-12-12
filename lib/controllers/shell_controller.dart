import 'package:get/get.dart';

/// Aba selecionada da barra de navegação inferior.
class ShellController extends GetxController {
  final index = 0.obs;

  void changeTab(int i) => index.value = i;
}
