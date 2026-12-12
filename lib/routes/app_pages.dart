import 'package:get/get.dart';

import '../bindings/app_bindings.dart';
import '../screens/login_screen.dart';
import '../screens/shell_screen.dart';
import '../screens/splash_screen.dart';
import '../screens/task_form_screen.dart';
import 'app_routes.dart';
import 'auth_middleware.dart';

/// Tabela de rotas: cada página ligada ao seu Binding.
class AppPages {
  static final pages = <GetPage<dynamic>>[
    GetPage(
      name: Routes.splash,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: Routes.login,
      page: () => const LoginScreen(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: Routes.home,
      page: () => const ShellScreen(),
      binding: ShellBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: Routes.form,
      page: () => const TaskFormScreen(),
      binding: TaskFormBinding(),
      middlewares: [AuthMiddleware()],
      transition: Transition.rightToLeft,
    ),
  ];

  /// Rota desconhecida (ex.: URL antiga no navegador): volta pela Splash.
  static final notFound = GetPage<dynamic>(
    name: Routes.notFound,
    page: () => const SplashScreen(),
    binding: SplashBinding(),
  );
}
