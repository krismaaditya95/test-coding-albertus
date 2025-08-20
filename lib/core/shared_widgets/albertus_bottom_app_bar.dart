

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_coding_albertus/config/themes/app_themes.dart';
import 'package:test_coding_albertus/main/presentation/home/getx/home_controller.dart';

class AlbertusBottomAppBar extends GetView<HomeController> {
  const AlbertusBottomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    List<Widget> menuItems = List.generate(controller.menu.length, (index){
      return InkWell(
        onTap: (){
          controller.bottomNavController.index = index;
        },
        child: Obx(() => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              controller.menu[index].icon,
              size: 24.0,
              color: controller.selectedMenuIndex.value == index ? AppThemes.cBlue : AppThemes.darkGrey,
            ),

            Text(
              controller.menu[index].text.toString(),
              style: TextStyle(
                fontSize: 12,
                color: controller.selectedMenuIndex.value == index ? AppThemes.cBlue : AppThemes.darkGrey,
              ),
            )
          ],
        )),
      );
    });

    return BottomAppBar(
      height: 68,
      color: AppThemes.whiteFFFCFB,
      elevation: 1.0,
      padding: EdgeInsets.zero,
      shadowColor: AppThemes.darkGrey,
      shape: const CircularNotchedRectangle(),
      notchMargin: 2.0,
      clipBehavior: Clip.antiAlias,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: menuItems,
      ),
    );
  }
}
