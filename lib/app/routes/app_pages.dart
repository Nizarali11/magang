import 'package:get/get.dart';
import 'package:magang/app/modules/home/bindings/home_binding.dart';
import 'package:magang/app/modules/home/views/auth_view.dart';
import '../modules/home/bindings/login_binding.dart';
import '../modules/home/views/home_view.dart';

import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: Routes.LOGIN,
      page: () => const AuthView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: Routes.HOME,
      page: () => HomeView(),
        binding: HomeBinding(),
    ),
  ];
}