import 'package:cartivo_app/features/auth/presentation/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/routes/app_routes.dart';


class AdminDashboardPage extends GetView<AuthController> {
  const AdminDashboardPage({super.key});

  void showUpdateProfileDialog() {
    controller.nameController.text = controller.user.value?.name ?? '';

    final formKey = GlobalKey<FormState>();

    Get.dialog(
      AlertDialog(
        title: const Text('Update Profile'),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: controller.nameController,
            decoration: const InputDecoration(
              labelText: 'Full Name',
              prefixIcon: Icon(Icons.person),
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter your name';
              }

              if (value.trim().length < 3) {
                return 'Name must be at least 3 characters';
              }

              return null;
            },
          ),
        ),
        actions: [
          TextButton(onPressed: Get.back, child: const Text('Cancel')),
          Obx(
            () => ElevatedButton(
              onPressed: controller.isLoading.value
                  ? null
                  : () {
                      if (formKey.currentState!.validate()) {
                        controller.updateUserProfile(
                          name: controller.nameController.text,
                        );
                      }
                    },
              child: controller.isLoading.value
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Update'),
            ),
          ),
        ],
      ),
      barrierDismissible: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            onPressed: controller.logout,
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Obx(() {
        final user = controller.user.value;

        if (user == null) {
          return const Center(child: Text('User information unavailable'));
        }

        return Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 45,
                  child: Icon(Icons.admin_panel_settings, size: 45),
                ),

                const SizedBox(height: 20),

                Text(
                  'Welcome, Admin',
                  style: Theme.of(context).textTheme.titleLarge,
                ),

                const SizedBox(height: 8),

                Text(
                  user.name,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),

                const SizedBox(height: 5),

                Text(user.email, style: Theme.of(context).textTheme.bodyMedium),

                const SizedBox(height: 10),

                Chip(
                  avatar: const Icon(Icons.verified_user),
                  label: Text(user.role.toUpperCase()),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: showUpdateProfileDialog,
                    icon: const Icon(Icons.edit),
                    label: const Text('Update Profile'),
                  ),
                ),

                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Get.toNamed(AppRoutes.changePassword);
                    },
                    icon: const Icon(Icons.lock),
                    label: const Text('Change Password'),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}