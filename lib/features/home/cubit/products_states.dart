import 'package:ecommerce_app/features/home/data/models/product_model.dart';

abstract class ProductsState {}

class InitialProductState extends ProductsState {}

class LoadingProductState extends ProductsState {}

class ErrorProductState extends ProductsState {
  final String message;
  ErrorProductState({required this.message});
}

class SuccessProductState extends ProductsState {
  List<ProductModel> products = [];
  SuccessProductState({required this.products});
}
