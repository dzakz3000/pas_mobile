import 'package:get/get.dart';

import 'package:pas_project/pages/detail_makanan_page.dart';
import 'package:pas_project/pages/list_makanan_page.dart';
import 'package:pas_project/pages/login_page_modified.dart';
import 'package:pas_project/pages/main_menu.dart';
import 'package:pas_project/pages/list_premier_page.dart';

class Routes {
  static const String login = '/login';
  static const String mainMenu = '/main_menu';
  static const String listMakanan = '/list_makanan';
  static const String detailMakanan = '/detail_makanan';
  static const String listPremier = '/list_premier_page';

  static final pages = [
    GetPage(name: login, page: () => LoginPageModified()),
    GetPage(name: mainMenu, page: () => MainMenu()),
    GetPage(name: listMakanan, page: () => ListMakananPage()),
    GetPage(name: detailMakanan, page: () => const DetailMakananPage()),
    GetPage(name: listPremier, page: () => ListPremierPage()),
  ];
}