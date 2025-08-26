import 'package:get/get.dart';

import '../core/classes/crud.dart';
import '../view/home/controller/home_controller.dart';

class HomeBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
    Get.put(Crud());

  }
}