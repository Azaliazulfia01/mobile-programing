// File: lib/app/routes/app_pages.dart

import 'package:get/get.dart';
// Import Home
import '../modules/home/views/home_view.dart';
import '../modules/home/bindings/home_binding.dart';
// Import Add Task
import '../modules/add_task/views/add_task_view.dart';
import '../modules/add_task/bindings/add_task_binding.dart';

// Import untuk Task Detail (diasumsikan sudah dibuat di Langkah 2)
// import '../modules/task_detail/views/task_detail_view.dart';
// import '../modules/task_detail/bindings/task_detail_binding.dart';


class AppPages {
  static final pages = [
    // Rute untuk Halaman Home (Rute awal '/')
    GetPage(
      name: '/', // Rute root
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    // Rute untuk Halaman Tambah Tugas
    GetPage(
      name: '/add-task',
      page: () => AddTaskView(),
      binding: AddTaskBinding(),
    ),
    // Anda bisa tambahkan rute Task Detail di sini:
    /*
    GetPage(
      name: '/task-detail',
      page: () => TaskDetailView(),
      binding: TaskDetailBinding(),
    ),
    */
  ];
}