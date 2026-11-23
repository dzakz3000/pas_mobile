import 'package:pas_project/menu/feat_page.dart';
import 'package:pas_project/menu/home_page.dart';
import 'package:pas_project/menu/profile_page.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import 'package:pas_project/models/menu_model.dart';

class DrawerControllerX extends GetxController {
  var selectedIndex = 0.obs;

  final List<MenuModel> menuItems = [
    MenuModel(title: 'Home', icon: Icons.dashboard),
    MenuModel(title: 'Feat', icon: Icons.people),
    MenuModel(title: 'Profile', icon: Icons.person),
  ];

  final List<Widget> pages = [
    const HomePage(),
    const FeatPage(),
    const ProfilePage(),
  ];

  void changePage(int index) {
    selectedIndex.value = index;
    Get.back();
  }
}