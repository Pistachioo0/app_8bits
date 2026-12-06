import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/services/auth_service.dart';
import '../../../routes/app_routes.dart';

class AuthController extends GetxController {
  final formKey = GlobalKey<FormState>();
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;
  final isLoading = false.obs;
  final isPasswordHidden = true.obs;

  @override
  void onInit() {
    super.onInit();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  void togglePassword() => isPasswordHidden.value = !isPasswordHidden.value;

  String? validateEmail(String? v) {
    if (v == null || v.trim().isEmpty) return 'Email wajib diisi';
    if (!GetUtils.isEmail(v.trim())) return 'Format email tidak valid';
    return null;
  }

  String? validatePassword(String? v) {
    if (v == null || v.isEmpty) return 'Sandi wajib diisi';
    if (v.length < 6) return 'Sandi minimal 6 karakter';
    return null;
  }

  String? validatePasswordConfirmation(String? value) {
    if (value == null || value.isEmpty) return 'Konfirmasi sandi wajib diisi';
    if (value != passwordController.text) return 'Sandi tidak cocok';
    return null;
  }

  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;
    isLoading.value = true;
    try {
      await AuthService.to.login(emailController.text, passwordController.text);
      final redirect = AuthService.to.redirectRoute;
      AuthService.to.redirectRoute = null;
      Get.offAllNamed(redirect ?? Routes.HOME);
    } catch (e) {
      Get.snackbar(
        'LOGIN GAGAL',
        AuthService.mapError(e),
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register() async {
    if (!formKey.currentState!.validate()) return;
    isLoading.value = true;
    try {
      await AuthService.to.register(
        emailController.text,
        passwordController.text,
      );
      final redirect = AuthService.to.redirectRoute;
      AuthService.to.redirectRoute = null;
      Get.offAllNamed(redirect ?? Routes.HOME);
    } catch (e) {
      Get.snackbar(
        'DAFTAR GAGAL',
        AuthService.mapError(e),
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
