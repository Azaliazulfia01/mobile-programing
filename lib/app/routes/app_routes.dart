// File: lib/app/modules/home/bindings/home_binding.dart

import 'package:get/get.dart';
import '../modules/home/controllers/task_controller.dart'; // Import TaskController Anda

class HomeBinding implements Bindings {
  @override
  void dependencies() {
    // Menggunakan Get.lazyPut untuk membuat TaskController hanya saat pertama kali dibutuhkan.
    Get.lazyPut<TaskController>(
          () => TaskController(),
    );
  }
}