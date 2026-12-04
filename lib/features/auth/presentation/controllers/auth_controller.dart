import 'package:cartivo_app/app/routes/app_routes.dart';
import 'package:cartivo_app/core/storage/token_storage.dart';
import 'package:cartivo_app/features/auth/domain/entities/user.dart';
import 'package:cartivo_app/features/auth/domain/usecases/change_password.dart';
import 'package:cartivo_app/features/auth/domain/usecases/forgot_password.dart';
import 'package:cartivo_app/features/auth/domain/usecases/get_current_user.dart';
import 'package:cartivo_app/features/auth/domain/usecases/login_user.dart';
import 'package:cartivo_app/features/auth/domain/usecases/logout_user.dart';
import 'package:cartivo_app/features/auth/domain/usecases/refresh_tokens.dart';
import 'package:cartivo_app/features/auth/domain/usecases/register_user.dart';
import 'package:cartivo_app/features/auth/domain/usecases/update_profile.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class AuthController extends GetxController {
  final RegisterUser registerUser;
  final ForgotPassword forgotPassword;
  final UpdateProfile updateProfile;
  final RefreshTokens refreshTokens;
  final LogoutUser logoutUser;
  final LoginUser loginUser;
  final GetCurrentUser getCurrentUser;
  final ChangePassword changePassword;
  final TokenStorage tokenStorage;

  AuthController({
    required this.registerUser,
    required this.forgotPassword,
    required this.updateProfile,
    required this.refreshTokens,
    required this.logoutUser,
    required this.loginUser,
    required this.getCurrentUser,
    required this.changePassword,
    required this.tokenStorage,
  });

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final newPasswordController = TextEditingController();
  final passwordController = TextEditingController();

  final Rxn<User> user = Rxn<User>();
  RxBool isLoading = false.obs;
  RxBool isAuthenticated = false.obs;
  final RxString errorMessage = ''.obs;
  final RxString successMessage = ''.obs;
  final List<String> roles = ['user', 'admin'];
  late final RxString selectedRole = roles.first.obs;

  @override
  void onInit() {
    super.onInit();
    checkAuthentication();
  }

  //checkAuthentication
  Future<bool> checkAuthentication() async {
    if (!await tokenStorage.hasTokens) {
      user.value = null;
      isAuthenticated.value = false;
      return false;
    }

    final success = await fetchCurrentUser();

    if (success) {
      navigateBasedOnRole();
      return true;
    }

    return false;
  }

  //navigateBasedOnRole
  void navigateBasedOnRole() {
    final Role = user.value?.role.toLowerCase().trim();

    switch (Role) {
      case 'admin':
        Get.offAllNamed(AppRoutes.adminDashboard);
        break;

      case 'user':
        Get.offAllNamed(AppRoutes.userDashboard);
        break;

      default:
        isAuthenticated.value = false;
        user.value = null;

        Get.offAllNamed(AppRoutes.login);
    }
  }

  //getCurrentUser
  Future<bool> fetchCurrentUser() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await getCurrentUser();

      user.value = result;
      isAuthenticated.value = true;

      return true;
    } catch (e) {
      errorMessage.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  //forgotpassword
  Future<bool> sendPasswordResetLink({required String email}) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      await forgotPassword(email: email);

      successMessage.value =
          'If the account exists, a reset link has been sent.';

      return true;
    } catch (e) {
      errorMessage.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  //login
  Future<bool> login({required String email, required String password}) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await loginUser(email: email, password: password);

      user.value = result;
      isAuthenticated.value = true;

      navigateBasedOnRole();

      return true;
    } catch (e) {
      errorMessage.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  //register
  Future<bool> register({
    required String name,
    required String email,
    required String password,
    String? role,
    String? adminKey,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await registerUser(
        name: name,
        email: email,
        password: password,
        role: selectedRole.value,
        adminKey: selectedRole.value == 'admin' ? adminKey ?? '' : '',
      );

      user.value = result;
      isAuthenticated.value = true;

      navigateBasedOnRole();

      return true;
    } catch (e) {
      errorMessage.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  //logout
  Future<void> logout() async {
    try {
      isLoading.value = true;
      await logoutUser();
      user.value = null;
      isAuthenticated.value = false;
      Get.offAllNamed('/login');
    } catch (e) {
      errorMessage.value = _getErrorMessage(e);
    } finally {
      isLoading.value = false;
    }
  }

  String _getErrorMessage(Object error) {
    final message = error.toString();

    return message.replaceFirst('Exception ', '');
  }

  //changePassword
    Future<bool> changePass({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      successMessage.value = '';

      await changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );

      successMessage.value = 'Password changed successfully';

      passwordController.clear();
      newPasswordController.clear();

      // Loading বন্ধ
      isLoading.value = false;

      // Change Password page থেকে Dashboard-এ ফিরে যাও
      if (Get.currentRoute == AppRoutes.changePassword) {
        Get.back();
      }

      Get.snackbar(
        'Success',
        successMessage.value,
        snackPosition: SnackPosition.BOTTOM,
      );

      return true;
    } on DioException catch (e) {
      final responseData = e.response?.data;

      errorMessage.value = responseData is Map
          ? responseData['message']?.toString() ?? 'Something went wrong'
          : 'Something went wrong';

      Get.snackbar(
        'Error',
        errorMessage.value,
        snackPosition: SnackPosition.BOTTOM,
      );

      return false;
    } catch (e) {
      errorMessage.value = e.toString();

      Get.snackbar(
        'Error',
        errorMessage.value,
        snackPosition: SnackPosition.BOTTOM,
      );

      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> updateUserProfile({required String name}) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      successMessage.value = '';

      final updatedUser = await updateProfile(name: name.trim());

      user.value = updatedUser;

      successMessage.value = 'Profile updated successfully';

      nameController.clear();

      // প্রথমে loading বন্ধ করো
      isLoading.value = false;

      // Dialog বন্ধ করো
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      Get.snackbar(
        'Success',
        successMessage.value,
        snackPosition: SnackPosition.BOTTOM,
      );

      return true;
    } on DioException catch (e) {
      final responseData = e.response?.data;

      errorMessage.value = responseData is Map
          ? responseData['message']?.toString() ?? 'Something went wrong'
          : 'Something went wrong';

      Get.snackbar(
        'Error',
        errorMessage.value,
        snackPosition: SnackPosition.BOTTOM,
      );

      return false;
    } catch (e) {
      errorMessage.value = e.toString();

      Get.snackbar(
        'Error',
        errorMessage.value,
        snackPosition: SnackPosition.BOTTOM,
      );

      return false;
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    newPasswordController.dispose();

    super.onClose();
  }
}