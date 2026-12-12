import 'package:get/get.dart';

import '../routes/app_routes.dart';

/// Sessão do usuário. Login simulado: e-mail com @ e senha de 6+ caracteres.
class AuthController extends GetxController {
  final isLoggedIn = false.obs;
  final userEmail = ''.obs;

  bool login(String email, String password) {
    if (!email.contains('@') || password.length < 6) return false;
    userEmail.value = email;
    isLoggedIn.value = true;
    return true;
  }

  void logout() {
    isLoggedIn.value = false;
    userEmail.value = '';
    Get.offAllNamed(Routes.login);
  }
}
