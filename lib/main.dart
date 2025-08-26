import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app_routes.dart';
import 'core/constants/translations.dart';
import 'core/services/api_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Get.putAsync<ApiService>(() async {
    final service = ApiService();
    await service.init();
    return service;
  });
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      getPages: AppRoutes.routes,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.black,
      ),
      locale: const Locale('ar', 'SA'),
      fallbackLocale: const Locale('en', 'US'),
      translations: AppTranslations(),
    );
  }
}
