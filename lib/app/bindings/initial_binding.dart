
import 'package:cartivo_app/core/network/dio_client.dart';
import 'package:cartivo_app/core/storage/token_storage.dart';
import 'package:cartivo_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:cartivo_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:cartivo_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:cartivo_app/features/auth/domain/usecases/change_password.dart';
import 'package:cartivo_app/features/auth/domain/usecases/forgot_password.dart';
import 'package:cartivo_app/features/auth/domain/usecases/get_current_user.dart';
import 'package:cartivo_app/features/auth/domain/usecases/login_user.dart';
import 'package:cartivo_app/features/auth/domain/usecases/logout_user.dart';
import 'package:cartivo_app/features/auth/domain/usecases/refresh_tokens.dart';
import 'package:cartivo_app/features/auth/domain/usecases/register_user.dart';
import 'package:cartivo_app/features/auth/domain/usecases/update_profile.dart';
import 'package:cartivo_app/features/auth/presentation/controllers/auth_controller.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(FlutterSecureStorage(), permanent: true);

    Get.put(TokenStorage(Get.find<FlutterSecureStorage>()), permanent: true);

    Get.put(DioClient(Get.find<TokenStorage>()), permanent: true);

    Get.put(AuthRemoteDataSource(Get.find<DioClient>().dio), permanent: true);

    Get.put<AuthRepository>(
      AuthRepositoryImpl(
        remoteDataSource: Get.find<AuthRemoteDataSource>(),
        tokenStorage: Get.find<TokenStorage>(),
      ),
      permanent: true,
    );

    Get.put(LoginUser(Get.find<AuthRepository>()), permanent: true);

    Get.put(LogoutUser(Get.find<AuthRepository>()), permanent: true);

    Get.put(GetCurrentUser(Get.find<AuthRepository>()), permanent: true);

    Get.put(RegisterUser(Get.find<AuthRepository>()), permanent: true);

    Get.put(ChangePassword(Get.find<AuthRepository>()), permanent: true);

    Get.put(ForgotPassword(Get.find<AuthRepository>()), permanent: true);

    Get.put(RefreshTokens(Get.find<AuthRepository>()), permanent: true);

    Get.put(UpdateProfile(Get.find<AuthRepository>()), permanent: true);

    Get.put(
      AuthController(
        registerUser: Get.find<RegisterUser>(),
        forgotPassword: Get.find<ForgotPassword>(),
        updateProfile: Get.find<UpdateProfile>(),
        refreshTokens:Get.find<RefreshTokens>() ,
        logoutUser: Get.find<LogoutUser>(),
        loginUser: Get.find<LoginUser>(),
        getCurrentUser: Get.find<GetCurrentUser>(),
        changePassword: Get.find<ChangePassword>(),
        tokenStorage: Get.find<TokenStorage>(),
      ),
      permanent: true,
    );

    //  Get.put(
    //   ProductFormController(
    //     createProduct: Get.find<CreateProduct>(),
    //     updateProduct: Get.find<UpdateProduct>(),
    //   ),
    // );
  }
}
