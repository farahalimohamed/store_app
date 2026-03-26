import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

class DioHelper {
  static Dio? _dio;
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _dio = Dio(BaseOptions(
      baseUrl: AppConstants.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
      },
    ));

    // Add interceptor for token
    _dio!.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        final token = _prefs?.getString(AppConstants.tokenKey);
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
      onError: (error, handler) {
        if (error.response?.statusCode == 401) {
          // Handle unauthorized
        }
        return handler.next(error);
      },
    ));
  }

  static Dio get instance {
    if (_dio == null) {
      throw Exception('DioHelper not initialized');
    }
    return _dio!;
  }

  static Future<Response> post(String path, {Map<String, dynamic>? data}) async {
    return await instance.post(path, data: data);
  }

  static Future<Response> get(String path, {Map<String, dynamic>? queryParams}) async {
    return await instance.get(path, queryParameters: queryParams);
  }

  static Future<Response> put(String path, {Map<String, dynamic>? data}) async {
    return await instance.put(path, data: data);
  }

  static Future<Response> delete(String path) async {
    return await instance.delete(path);
  }
}