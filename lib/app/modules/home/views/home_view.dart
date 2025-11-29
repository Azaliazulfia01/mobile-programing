// File: lib/app/modules/home/views/home_view.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/task_controller.dart'; // Import TaskController (bukan Home Controller)

class HomeView extends GetView<TaskController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Task Management"),
        centerTitle: true,
        actions: [
          // Obx digunakan untuk mengamati nilai yang berubah (completedTasks/totalTasks)
          Obx(
                () => Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Text(
                  // Menampilkan status tugas, e.g., "5/10"
                  "${controller.completedTasks}/${controller.totalTasks}",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Obx(
            () => ListView.builder(
          itemCount: controller.tasks.length,
          itemBuilder: (context, index) {
            final task = controller.tasks[index];
            return ListTile(
              onTap: () {
                // Navigasi ke halaman detail tugas (belum diimplementasikan)
                Get.toNamed("/task-detail", arguments: task);
              },
              title: Text(
                task.title,
                style: TextStyle(
                  // Teks dicoret jika tugas selesai
                  decoration: task.isCompleted
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
              ),
              subtitle: Text(task.description),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Checkbox untuk mengubah status tugas
                  Checkbox(
                    value: task.isCompleted,
                    onChanged: (val) {
                      // Panggil metode toggleTaskStatus saat checkbox diklik
                      controller.toggleTaskStatus(task.id);
                    },
                  ),
                  // Icon button untuk menghapus tugas
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      // Panggil metode deleteTask saat tombol diklik
                      controller.deleteTask(task.id);
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
      // Floating button untuk navigasi ke halaman tambah tugas
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Get.toNamed("/add-task");
        },
      ),
    );
  }
}