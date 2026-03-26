import 'package:ecommerce_app/core/constants/app_constants.dart';
import 'package:ecommerce_app/core/helpers/dio_helper.dart';

import '../models/product_model.dart';

class HomeRepo {
  Future<List<ProductModel>> getProducts({int limit = 20}) async {
    try {
      final response = await DioHelper.get(
        AppConstants.productsEndpoint,
        queryParams: {'limit': limit},
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['products'];
        return data.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load products');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}