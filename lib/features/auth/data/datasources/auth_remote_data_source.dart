import 'package:dio/dio.dart';

import '../../../../core/constants/api_constants.dart';

import '../models/user_model.dart';
import '../models/auth_response_model.dart';
import '../models/auth_tokens_model.dart';

class AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSource(this.dio);

  Future<AuthResponseModel> register({
    required String name,
    required String email,
    required String password,
    String? role,
    String? adminKey,
  }) async {
    final body = <String, dynamic>{
      'name': name,
      'email': email,
      'password': password,
    };

    if (role != null) body['role'] = role;

    if (adminKey != null && adminKey.isNotEmpty) {
      body["adminKey"] = adminKey;
    }

    final response = await dio.post(
      ApiConstants.register,
      data: body,
      options: Options(extra: {'skipAuth': true}),
    );

    return AuthResponseModel.fromJson(
      response.data['data'],
    );
  }

  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    final response = await dio.post(
      ApiConstants.login,
      data: {
        'email': email,
        'password': password,
      },
      options: Options(extra: {'skipAuth': true}),
    );

    return AuthResponseModel.fromJson(
      response.data['data'],
    );
  }

  Future<AuthTokensModel> refreshTokens(
    String refreshToken,
  ) async {
    final response = await dio.post(
      ApiConstants.refreshToken,
      data: {'refreshToken': refreshToken},
      options: Options(extra: {'skipAuth': true}),
    );

    return AuthTokensModel.fromJson(
      response.data['data'],
    );
  }

  Future<UserModel> getCurrentUser() async {
    final response = await dio.get(ApiConstants.me);

    return UserModel.fromJson(response.data['data']);
  }

  Future<void> logout() async {
    await dio.post(ApiConstants.logout);
  }

  Future<AuthTokensModel> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final response = await dio.patch(
      ApiConstants.changePassword,
      data: {
        'currentPassword': currentPassword,
        'newPassword': newPassword,
      },
    );

    return AuthTokensModel.fromJson(
      response.data['data'],
    );
  }

  Future<void> forgotPassword({
    required String email,
  }) async {
    await dio.post(
      ApiConstants.forgotPassword,
      data: {'email': email},
      options: Options(extra: {'skipAuth': true}),
    );
  }

  Future<UserModel> updateProfile({
    required String name,
  }) async {
    final response = await dio.patch(
      ApiConstants.me,
      data: {'name': name},
    );

    return UserModel.fromJson(response.data['data']);
  }
}
