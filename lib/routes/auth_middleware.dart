import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import 'app_routes.dart';

/// Protege rotas: sem login, redireciona para a tela de Login.
class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final logged = Get.isRegistered<AuthController>() &&
        Get.find<AuthController>().isLoggedIn.value;
    return logged ? null : const RouteSettings(name: Routes.login);
  }
}
