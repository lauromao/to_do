import 'package:get/get.dart';

import '../routes/app_routes.dart';
import 'auth_controller.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    Future.delayed(const Duration(seconds: 2), () {
      final logged = Get.find<AuthController>().isLoggedIn.value;
      Get.offNamed(logged ? Routes.home : Routes.login);
    });
  }
}
