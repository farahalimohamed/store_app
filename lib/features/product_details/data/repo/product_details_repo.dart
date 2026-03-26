import 'package:ecommerce_app/core/constants/app_constants.dart';
import 'package:ecommerce_app/core/helpers/dio_helper.dart';
import '../../../home/data/models/product_model.dart';

class ProductDetailsRepo {
  Future<ProductModel> getProductDetails(int productId) async {
    try {
      final response = await DioHelper.get(
        '${AppConstants.productsEndpoint}/$productId',
      );

      if (response.statusCode == 200) {
        return ProductModel.fromJson(response.data);
      } else {
        throw Exception('Failed to load product details');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}