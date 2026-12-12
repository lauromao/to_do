import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../routes/app_routes.dart';
import 'auth_controller.dart';

class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  final obscure = true.obs;
  final loading = false.obs;

  String? validateEmail(String? v) =>
      (v == null || !v.contains('@')) ? 'Digite um e-mail válido' : null;

  String? validatePassword(String? v) =>
      (v == null || v.length < 6) ? 'Mínimo de 6 caracteres' : null;

  Future<void> submit() async {
    if (!formKey.currentState!.validate()) return;
    loading.value = true;
    await Future.delayed(const Duration(milliseconds: 600)); // simula a rede
    final ok = Get.find<AuthController>()
        .login(emailCtrl.text.trim(), passCtrl.text);
    loading.value = false;
    if (ok) Get.offAllNamed(Routes.home);
  }

  @override
  void onClose() {
    emailCtrl.dispose();
    passCtrl.dispose();
    super.onClose();
  }
}
