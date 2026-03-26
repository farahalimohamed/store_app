import 'package:ecommerce_app/features/auth/presentation/cubit/login_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repo/auth_repo.dart';
import '../../data/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';


class AuthCubit extends Cubit<AuthState> {
  final AuthRepo _authRepo;

  AuthCubit(this._authRepo) : super(AuthInitial()) {
    checkAuthStatus();
  }

  Future<void> checkAuthStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token != null && token.isNotEmpty) {
      // If token exists, consider user authenticated
      // You can also verify token with server here
      emit(AuthAuthenticated(UserModel(id: 0, username: '', email: '', token: token)));
    } else {
      emit(AuthInitial());
    }
  }

  Future<void> login(String username, String password) async {
    emit(AuthLoading());
    try {
      final user = await _authRepo.login(username, password);
      // Save token to SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', user.token);
      emit(AuthAuthenticated(user));
      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  void logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    emit(AuthInitial());
  }
}