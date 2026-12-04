import 'package:cartivo_app/features/auth/domain/usecases/change_password.dart';
import 'package:cartivo_app/features/auth/presentation/pages/change_password_page.dart';

import 'package:cartivo_app/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:cartivo_app/features/products/presentation/pages/product_page.dart';
import 'package:cartivo_app/features/user_dashboard/presentation/pages/user_dashboard_page.dart';
import 'package:get/get.dart';

import '../../features/auth/presentation/pages/splash_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';

import '../../features/admin_dashboard/presentation/pages/admin_dashboard_page.dart';

import '../middleware/role_middleware.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.splash, page: () => const SplashPage()),

    GetPage(name: AppRoutes.login, page: () => const LoginPage()),

    GetPage(name: AppRoutes.register, page: () => const RegisterPage()),

     GetPage(name: AppRoutes.changePassword, page: () => const ChangePasswordPage()),

    GetPage(
      name: AppRoutes.userDashboard,
      page: () => const UserDashboardPage(),
      middlewares: [RoleMiddleware('user')],
    ),

    GetPage(
      name: AppRoutes.adminDashboard,
      page: () => const AdminDashboardPage(),
      middlewares: [RoleMiddleware('admin')],
    ),
     GetPage(
      name: AppRoutes.forgotPassword,
      page: () => const ForgotPasswordPage(),
    ),
    GetPage(name: AppRoutes.productsPage, page: () => const ProductPage()),
  ];
}
