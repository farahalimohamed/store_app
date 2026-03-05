import 'package:ecommerce_app/core/routing/routes.dart';
import 'package:ecommerce_app/features/home/views/home_screen.dart';
import 'package:ecommerce_app/features/login/views/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppRouter {
  final SharedPreferences prefs;
  AppRouter({required this.prefs});
  Route generateRoute(RouteSettings settings) {
    switch(settings.name){
      case Routes.homeScreen:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case Routes.loginScreen:
        return MaterialPageRoute(builder: (_) => LoginScreen(prefs: prefs));
      default:
        return MaterialPageRoute(builder:
        (_) => Scaffold(
          body: Center(
            child: Text('No route  defined for ${settings.name}'),
          ),
        )
        );
    }
  }
}