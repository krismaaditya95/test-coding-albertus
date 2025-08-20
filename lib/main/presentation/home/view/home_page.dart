

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_coding_albertus/core/shared_widgets/albertus_bottom_app_bar.dart';
import 'package:test_coding_albertus/main/presentation/dashboard/getx/dashboard_binding.dart';
import 'package:test_coding_albertus/main/presentation/dashboard/view/dashboard_page.dart';
import 'package:test_coding_albertus/main/presentation/home/getx/home_controller.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: TabBarView(
        physics: NeverScrollableScrollPhysics(),
          controller: controller.bottomNavController,
          children: [
            Builder(builder: (context){
              DashboardBinding().dependencies();
              return const DashboardPage();
            }),
            Builder(builder: (context){
              DashboardBinding().dependencies();
              return const DashboardPage();
            }),
            Builder(builder: (context){
              DashboardBinding().dependencies();
              return const DashboardPage();
            }),
            Builder(builder: (context){
              DashboardBinding().dependencies();
              return const DashboardPage();
            }),
          ]
      ),

      bottomNavigationBar: AlbertusBottomAppBar(),
    );
  }
}
