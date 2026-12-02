import 'package:cartivo_app/app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../features/auth/presentation/controllers/auth_controller.dart';

class AdminDashboardPage extends GetView<AuthController> {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            onPressed: controller.logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Obx(() {
        final user = controller.user.value;

        if (user == null) {
          return const Center(
            child: Text('Admin information unavailable'),
          );
        }

        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Welcome Admin, ${user.name}'),
              Text(user.email),
              Text('Role: ${user.role}'),
                 TextButton(
              onPressed: () {
                Get.toNamed(AppRoutes.changePassword);
              },
              child: const Text('Change password'),
            )
            ],
          ),
        );
      }),
    );
  }
}
