import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../features/auth/presentation/controllers/auth_controller.dart';
import '../routes/app_routes.dart';

class RoleMiddleware extends GetMiddleware {
  final String requiredRole;

  RoleMiddleware(this.requiredRole);

  @override
  RouteSettings? redirect(String? route) {
    final controller = Get.find<AuthController>();

    final currentRole =
        controller.user.value?.role.toLowerCase().trim();

    if (!controller.isAuthenticated.value) {
      return const RouteSettings(
        name: AppRoutes.login,
      );
    }

    if (currentRole != requiredRole) {
      if (currentRole == 'admin') {
        return const RouteSettings(
          name: AppRoutes.adminDashboard,
        );
      }

      if (currentRole == 'user') {
        return const RouteSettings(
          name: AppRoutes.userDashboard,
        );
      }

      return const RouteSettings(
        name: AppRoutes.login,
      );
    }

    return null;
  }
}
