import 'dart:async';

import 'package:dio/dio.dart';

import '../constants/api_constants.dart';
import '../storage/token_storage.dart';

class AuthInterceptor extends Interceptor {
  final Dio dio;
  final TokenStorage tokenStorage;

  Future<String>? _refreshFuture;

  AuthInterceptor({
    required this.dio,
    required this.tokenStorage,
  });

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.extra['skipAuth'] == true) {
      return handler.next(options);
    }

    final token = await tokenStorage.getAccessToken();

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final request = err.requestOptions;

    final isUnauthorized = err.response?.statusCode == 401;
    final alreadyRetried = request.extra['retried'] == true;
    final isRefreshRequest =
        request.path.endsWith(ApiConstants.refreshToken);

    if (!isUnauthorized || alreadyRetried || isRefreshRequest) {
      return handler.next(err);
    }

    final future = _refreshFuture ??= _refreshAccessToken();

    try {
      final newAccessToken = await future;

      request.headers['Authorization'] =
          'Bearer $newAccessToken';

      request.extra['retried'] = true;

      final response = await dio.fetch(request);

      handler.resolve(response);
    } catch (_) {
      await tokenStorage.clearTokens();
      handler.next(err);
    } finally {
      if (identical(_refreshFuture, future)) {
        _refreshFuture = null;
      }
    }
  }

  Future<String> _refreshAccessToken() async {
    final refreshToken = await tokenStorage.getRefreshToken();

    if (refreshToken == null || refreshToken.isEmpty) {
      throw Exception('Refresh token not found');
    }

    final refreshDio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );

    final response = await refreshDio.post(
      ApiConstants.refreshToken,
      data: {'refreshToken': refreshToken},
    );

    final data = response.data['data'];

    final accessToken = data['accessToken'] as String;
    final newRefreshToken = data['refreshToken'] as String;

    await tokenStorage.saveTokens(
      accessToken: accessToken,
      refreshToken: newRefreshToken,
    );

    return accessToken;
  }
}
