import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';

class ForgotPasswordPage extends GetView<AuthController> {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Forgot Password')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: controller.emailController,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [
                AutofillHints.username,
                AutofillHints.email,
              ],
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Obx(() {
              return ElevatedButton(
                onPressed: controller.isLoading.value
                    ? null
                    : () async {
                        await controller.sendPasswordResetLink(
                          email: controller.emailController.text
                              .trim()
                              .toString(),
                        );
                      },
                child: controller.isLoading.value
                    ? const CircularProgressIndicator()
                    : const Text('Send Password Reset Link'),
              );
            }),
            const SizedBox(height: 12),

            Obx(() {
              if (controller.successMessage.value.isEmpty) {
                return const SizedBox.shrink();
              }

              return Text(
                controller.successMessage.value,
                style: const TextStyle(color: Colors.green),
              );
            }),
          ],
        ),
      ),
    );
  }
}