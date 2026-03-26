import 'package:ecommerce_app/features/home/data/models/product_model.dart';

abstract class ProductDetailsState {
  const ProductDetailsState();

  @override
  List<Object?> get props => [];
}

class ProductDetailsInitial extends ProductDetailsState {}

class ProductDetailsLoading extends ProductDetailsState {}

class ProductDetailsLoaded extends ProductDetailsState {
  final ProductModel product;
  const ProductDetailsLoaded(this.product);

  @override
  List<Object?> get props => [product];
}

class ProductDetailsError extends ProductDetailsState {
  final String message;
  const ProductDetailsError(this.message);

  @override
  List<Object?> get props => [message];
}

class ProductDetailsQuantityChanged extends ProductDetailsState {
  final int quantity;
  const ProductDetailsQuantityChanged(this.quantity);

  @override
  List<Object?> get props => [quantity];
}

class ProductDetailsAddedToCart extends ProductDetailsState {
  final ProductModel product;
  final int quantity;
  const ProductDetailsAddedToCart(this.product, this.quantity);

  @override
  List<Object?> get props => [product, quantity];
}