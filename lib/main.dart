import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:magang/app/routes/app_routes.dart';

import 'app/routes/app_pages.dart';

void main() {
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.LOGIN,
      getPages: AppPages.routes,
    ),
  );
}