import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/auth_service.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  int? get priority => 1;

  @override
  RouteSettings? redirect(String? route) {
    if (!AuthService.to.isLoggedIn.value) {
      AuthService.to.redirectRoute = route;
      Get.snackbar('Akses Dibatasi', 'LOGIN DULU UNTUK MENYIMPAN GAME!', backgroundColor: Colors.redAccent, colorText: Colors.white);
      return const RouteSettings(name: '/login');
    }
    return null;
  }
}
