import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:invoice/app/bindings/app_bindings.dart';
import 'package:invoice/app/routes/app_routes.dart';
import 'app/routes/app_pages.dart';
import 'app/theme/app_theme.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
  title: 'Invoice App',
  debugShowCheckedModeBanner: false,
  theme: AppTheme.lightTheme,
  initialRoute: Routes.DASHBOARD,
  getPages: AppPages.routes,
  initialBinding: AppBindings(), // 👈 ADD THIS
);
  }
}