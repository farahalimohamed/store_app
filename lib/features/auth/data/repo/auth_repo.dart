import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/constants/app_constants.dart';
import '../models/user_model.dart';

class AuthRepo {
  final Dio _dio;

  AuthRepo(this._dio);

  Future<UserModel> login(String username, String password) async {
    try {
      final response = await _dio.post(
        '${AppConstants.baseUrl}/auth/login',
        data: {
          'username': username,
          'password': password,
        },
      );

      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data);
      } else {
        throw Exception('Login failed');
      }
    } catch (e) {
      throw Exception('Invalid username or password');
    }
  }
}