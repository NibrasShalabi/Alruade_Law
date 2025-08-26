import 'package:alruade_law/view/home/screen/home_screen.dart';
import 'package:get/get.dart';

import 'bindings/initialize_binding.dart';

class AppRoutes {
 static final routes = [
  GetPage(
   name: '/',
   page: () => const HomeScreen(),
   binding: HomeBinding(),
  ),
 ];
}