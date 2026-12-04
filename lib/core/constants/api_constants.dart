class ApiConstants {
  ApiConstants._();

  static const String baseUrl =
      'https://marketplace-api-rouge.vercel.app/api/v1';

  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String refreshToken = '/auth/refresh-token';
  static const String logout = '/auth/logout';
  static const String changePassword = '/auth/change-password';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  static const String me = '/auth/me';

  static const String imageBaseUrl = 'https://crud.devjahidhasan.com';

  static const String products = '/products/shop';
  static const String tasks = '/tasks';
  static const int imageMaxSize = 2 * 1024 * 1024;
  static String getProductImageUrl(String imagePath) {
    if (imagePath.startsWith('http://') || imagePath.startsWith('https://')) {
      return imagePath;
    }

    return Uri.parse(ApiConstants.imageBaseUrl).resolve(imagePath).toString();
  }
}
