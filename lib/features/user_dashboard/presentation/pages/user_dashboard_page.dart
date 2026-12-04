import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../features/auth/presentation/controllers/auth_controller.dart';

class UserDashboardPage extends GetView<AuthController> {
  const UserDashboardPage({super.key});

  void showUpdateProfileDialog() {
    final formKey = GlobalKey<FormState>();

    controller.nameController.text = controller.user.value?.name ?? '';

    Get.dialog(
      AlertDialog(
        title: const Text('Update Profile'),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: controller.nameController,
            autofocus: true,
            decoration: const InputDecoration(
              labelText: 'Full Name',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person_outline),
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
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          Obx(
            () => ElevatedButton(
              onPressed: controller.isLoading.value
                  ? null
                  : () async {
                      if (!formKey.currentState!.validate()) {
                        return;
                      }

                      await controller.updateUserProfile(
                        name: controller.nameController.text,
                      );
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Dashboard'),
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
                  child: Icon(Icons.person, size: 50),
                ),

                const SizedBox(height: 20),

                Text(
                  'Welcome, ${user.name}',
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 8),

                Text(user.email),

                const SizedBox(height: 8),

                Chip(
                  avatar: const Icon(Icons.verified_user),
                  label: Text('Role: ${user.role}'),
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
                    icon: const Icon(Icons.lock_outline),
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