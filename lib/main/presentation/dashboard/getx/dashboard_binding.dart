

import 'package:get/get.dart';
import 'package:test_coding_albertus/main/presentation/dashboard/getx/dashboard_controller.dart';

class DashboardBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(DashboardController());
  }
}