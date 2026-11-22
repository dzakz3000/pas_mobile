import 'package:get/get.dart';

import 'pages/detail_makanan_page.dart';
import 'pages/list_makanan_page.dart';
import 'pages/login_page_modified.dart';
import 'pages/main_menu.dart';

class Routes {
  static const String login = '/login';
  static const String mainMenu = '/main_menu';
  static const String listMakanan = '/list_makanan';
  static const String detailMakanan = '/detail_makanan';

  static final pages = [
    GetPage(name: login, page: () => LoginPageModified()),
    GetPage(name: mainMenu, page: () => MainMenu()),
    GetPage(name: listMakanan, page: () => ListMakananPage()),
    GetPage(name: detailMakanan, page: () => const DetailMakananPage()),
  ];
}