

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_coding_albertus/config/routes/app_routes.dart';
import 'package:test_coding_albertus/config/themes/app_themes.dart';

class LoginController extends GetxController{

  final formKey = GlobalKey<FormState>();

  TextEditingController usernameEmailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  Future<void> loginUsernamePassword() async {

    final username = usernameEmailController.text;
    final password = passwordController.text;

    if(username == "adit" && password == "adit"){
      Get.snackbar('Login sukses !', '', snackPosition: SnackPosition.BOTTOM, colorText: AppThemes.black0F0E0E);
      Get.offAllNamed(homePageRoute);
    }else{
      Get.snackbar('Login gagal !', '', snackPosition: SnackPosition.BOTTOM, colorText: AppThemes.black0F0E0E);
    }
  }
}