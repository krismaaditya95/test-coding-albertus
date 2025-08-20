import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_coding_albertus/main/data/model/navigation_bar_item.dart';

class HomeController extends GetxController with GetTickerProviderStateMixin{

  var selectedMenuIndex = 0.obs;

  late TabController bottomNavController;

  final List<NavigationBarItem> menu = <NavigationBarItem>[
    NavigationBarItem(
      icon: Icons.image,
      text: 'Gallery'
    ),
    NavigationBarItem(
        icon: Icons.search,
        text: 'Search'
    ),
    NavigationBarItem(
        icon: Icons.account_circle_outlined,
        text: 'Profile'
    ),
    NavigationBarItem(
        icon: CupertinoIcons.bars,
        text: 'More'
    ),

  ];


  @override
  void onInit() {
    super.onInit();

    bottomNavController = TabController(length: 4, vsync: this, initialIndex: 0);

    bottomNavController.addListener((){
      selectedMenuIndex.value = bottomNavController.index;
    });
  }
}