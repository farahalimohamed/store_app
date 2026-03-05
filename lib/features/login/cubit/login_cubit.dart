import 'package:dio/dio.dart';
import 'package:ecommerce_app/features/login/cubit/login_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginCubit extends Cubit<LoginStates>{
  LoginCubit(this.dio, this.prefs):super(InitialState());
  final Dio dio;
  final SharedPreferences prefs;
  Future<void> login ({required String username, required String password}) async {
    emit(LoginLoadingState());
    try{
      final res = await dio.post('https://dummyjson.com/auth/login',
          data: {
            "username": username,
            "password":password
          },
          options: Options(
              headers: {
                "Content-Type": "application/json",
              }
          )
      );
      if(res.statusCode == 200){
        final String token = res.data['accessToken'];
        await prefs.setString('token', token);
        await prefs.setBool('isLoggedIn', true);

        emit(LoginSuccessState());
      } else {
        emit(ErrorLoginState(message: 'Login failed'));
      }
    } catch(e){
      emit(ErrorLoginState(message: e.toString()));
    }

  }
}