import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../models/login_model.dart';
import '../routes.dart';

class LoginController extends GetxController {
  final TextEditingController txtUsername = TextEditingController();
  final TextEditingController txtPassword = TextEditingController();

  final loginModel = Rxn<LoginModel>();
  final isLoading = false.obs;

  // Hit API login
  Future<void> login() async {
    if (txtUsername.text.trim().isEmpty || txtPassword.text.trim().isEmpty) {
      Get.snackbar('Error', 'Username dan password harus terisi');
      return;
    }

    try {
      isLoading.value = true;
      final url = Uri.parse('https://mediadwi.com/api/latihan/login');

      final response = await http.post(url, body: {
        'username': txtUsername.text.trim(),
        'password': txtPassword.text.trim(),
      });

      isLoading.value = false;

      if (response.statusCode == 200) {
        loginModel.value = loginModelFromJson(response.body);

        final message = loginModel.value?.message?.trim().toLowerCase() ?? '';

        if (message == 'login success') {
          Get.snackbar('Berhasil', loginModel.value?.message ?? 'Login success');
          // Pindah ke halaman dengan bottom navigation (Home/History/Profile)
          Get.offNamed(Routes.mainMenu);
        } else {
          Get.snackbar('Gagal', loginModel.value?.message ?? 'Login gagal');
        }
      } else {
        Get.snackbar('Gagal', 'Cek internet connection');
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Gagal', e.toString());
    }
  }
}