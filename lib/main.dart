import 'package:ecommerce_app/core/routing/app_route.dart';
import 'package:ecommerce_app/core/routing/routes.dart';
import 'package:ecommerce_app/features/home/views/home_screen.dart';
import 'package:ecommerce_app/features/login/views/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

  runApp(MyApp(isLoggedIn: isLoggedIn, prefs: prefs, appRouter: AppRouter(prefs: prefs), ));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  final SharedPreferences prefs;
  final AppRouter? appRouter;
  const MyApp({super.key, required this.isLoggedIn, required this.prefs, this.appRouter,});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: isLoggedIn ? Routes.homeScreen : Routes.loginScreen,
      onGenerateRoute: appRouter?.generateRoute,
    );
  }
}
