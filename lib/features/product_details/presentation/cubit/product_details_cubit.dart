import 'package:ecommerce_app/features/home/data/models/product_model.dart';
import 'package:ecommerce_app/features/product_details/presentation/cubit/product_details_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repo/product_details_repo.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  final ProductDetailsRepo _repo;
  int _quantity = 1;

  ProductDetailsCubit(this._repo) : super(ProductDetailsInitial());

  int get quantity => _quantity;

  Future<void> loadProductDetails(int productId) async {
    emit(ProductDetailsLoading());
    try {
      final product = await _repo.getProductDetails(productId);
      emit(ProductDetailsLoaded(product));
    } catch (e) {
      emit(ProductDetailsError(e.toString()));
    }
  }

  void increaseQuantity() {
    _quantity++;
    emit(ProductDetailsQuantityChanged(_quantity));
  }

  void decreaseQuantity() {
    if (_quantity > 1) {
      _quantity--;
      emit(ProductDetailsQuantityChanged(_quantity));
    }
  }

  void addToCart(ProductModel product) {
    // Add to cart logic
    emit(ProductDetailsAddedToCart(product, _quantity));
  }
}