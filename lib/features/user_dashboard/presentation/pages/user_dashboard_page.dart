import 'package:cartivo_app/app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../features/auth/presentation/controllers/auth_controller.dart';

class UserDashboardPage extends GetView<AuthController> {
  const UserDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Dashboard'),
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
            child: Text('User information unavailable'),
          );
        }

        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Welcome, ${user.name}'),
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
