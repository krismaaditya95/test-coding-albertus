import 'package:get/get.dart';
import 'package:test_coding_albertus/main/presentation/home/getx/home_controller.dart';

class HomeBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(HomeController());
  }
}