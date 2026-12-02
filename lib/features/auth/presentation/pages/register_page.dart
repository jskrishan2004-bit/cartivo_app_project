
import 'package:cartivo_app/features/auth/presentation/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterPage extends GetView<AuthController> {
  const RegisterPage({super.key});

    void submitRegistration() {
    controller.register(
      name: controller.nameController.text,
      email: controller.emailController.text,
      password: controller.passwordController.text,
      role: controller.selectedRole.value,
      adminKey: controller.selectedRole.value == 'admin' ? 'admin' : '',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: controller.nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: controller.emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: controller.passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

             Obx(
              () => DropdownButton<String>(
                isExpanded: true,
                value: controller.selectedRole.value,
                items: controller.roles.map((role) {
                  return DropdownMenuItem(value: role, child: Text(role));
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    controller.selectedRole.value = value;
                  }
                },
              ),
            ),

            const SizedBox(height: 20),

            Obx(() {
              return ElevatedButton(
                onPressed: controller.isLoading.value
                    ? null
                    : () async {
                        await controller.register(
                          name: controller.nameController.text.trim(),
                          email: controller.emailController.text.trim(),
                          password: controller.passwordController.text,
                          role: controller.selectedRole.value,
                          adminKey: controller.selectedRole.value == 'admin'
                              ? '51f9fce486e514ec47043f22db7fc0352a4957e7865f3d1e'
                              : '',
                        );
                      },
                child: controller.isLoading.value
                    ? const CircularProgressIndicator()
                    : const Text('Register'),
              );
            }),

              Obx(() {
                if (controller.errorMessage.value.isEmpty) {
                  return const SizedBox.shrink();
                }
          
                return Text(
                  controller.errorMessage.value,
                  style: const TextStyle(color: Colors.red),
                );
              }),
          ],
        ),
      ),
    );
  }
}
