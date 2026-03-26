class AppConstants {
  // API
  static const String baseUrl = 'https://dummyjson.com';

  // Endpoints
  static const String loginEndpoint = '/auth/login';
  static const String productsEndpoint = '/products';

  // Shared Preferences
  static const String tokenKey = 'token';
  static const String isLoggedInKey = 'isLoggedIn';
  static const String userKey = 'user';

  // Pagination
  static const int pageSize = 10;
  static const int initialPage = 1;
}