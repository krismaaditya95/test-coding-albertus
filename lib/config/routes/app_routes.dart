


import 'package:get/get.dart';
import 'package:test_coding_albertus/main/presentation/dashboard/getx/dashboard_binding.dart';
import 'package:test_coding_albertus/main/presentation/dashboard/view/dashboard_page.dart';
import 'package:test_coding_albertus/main/presentation/home/getx/home_binding.dart';
import 'package:test_coding_albertus/main/presentation/home/view/home_page.dart';
import 'package:test_coding_albertus/main/presentation/login/getx/login_binding.dart';
import 'package:test_coding_albertus/main/presentation/login/view/login_page.dart';

const String loginPageRoute = '/login-page-screen';
const String homePageRoute = '/home-page-screen';
const String dashboardPageRoute = '/dashboard-page-screen';

final appRoutes = [
  GetPage(
      name: loginPageRoute,
      page: () => LoginPage(),
      binding: LoginBinding()
  ),

  GetPage(
      name: homePageRoute,
      page: () => HomePage(),
      binding: HomeBinding()
  ),

  GetPage(
      name: dashboardPageRoute,
      page: () => DashboardPage(),
      binding: DashboardBinding()
  ),




];