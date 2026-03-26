import 'package:flutter_test/flutter_test.dart';
import 'package:ecommerce_app/main.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';

void main() {
  testWidgets('App starts with splash screen', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});

    final dio = Dio(BaseOptions(baseUrl: 'https://dummyjson.com'));

    await tester.pumpWidget(MyApp(dio: dio));

    expect(find.text('ShopHub'), findsOneWidget);
    expect(find.text('Your favorite shopping destination'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));

    await tester.pumpAndSettle();
    expect(find.text('Welcome Back!'), findsOneWidget);
  });
}