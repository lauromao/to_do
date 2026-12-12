import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../controllers/login_controller.dart';
import '../controllers/settings_controller.dart';
import '../controllers/shell_controller.dart';
import '../controllers/splash_controller.dart';
import '../controllers/task_controller.dart';
import '../controllers/task_form_controller.dart';

/// Controllers que vivem durante o app inteiro.
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<AuthController>(AuthController(), permanent: true);
    Get.put<TaskController>(TaskController(), permanent: true);
    Get.put<SettingsController>(SettingsController(), permanent: true);
  }
}

/// Os demais são criados ao abrir a rota e removidos ao sair dela.
class SplashBinding extends Bindings {
  @override
  void dependencies() => Get.put<SplashController>(SplashController());
}

class LoginBinding extends Bindings {
  @override
  void dependencies() =>
      Get.lazyPut<LoginController>(() => LoginController());
}

class ShellBinding extends Bindings {
  @override
  void dependencies() =>
      Get.lazyPut<ShellController>(() => ShellController());
}

class TaskFormBinding extends Bindings {
  @override
  void dependencies() =>
      Get.lazyPut<TaskFormController>(() => TaskFormController());
}
