import 'package:ecommerce_app/features/auth/presentation/cubit/login_cubit.dart';
import 'package:ecommerce_app/features/auth/presentation/views/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'core/helpers/dio_helper.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/data/repo/auth_repo.dart';
import 'features/home/data/repo/home_repo.dart';
import 'features/home/presentation/cubit/home_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await DioHelper.init();
  final dio = Dio(BaseOptions(baseUrl: 'https://dummyjson.com'));

  runApp(MyApp(dio: dio));
}

class MyApp extends StatelessWidget {
  final Dio dio;

  const MyApp({super.key, required this.dio});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit(AuthRepo(dio))),
        BlocProvider(create: (_) => HomeCubit(HomeRepo())),
      ],
      child: MaterialApp(
        title: 'ShopHub',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const SplashScreen(),
      ),
    );
  }
}