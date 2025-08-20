import 'package:get/get.dart';
import 'package:test_coding_albertus/main/presentation/login/getx/login_controller.dart';

class LoginBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(LoginController());
  }
}