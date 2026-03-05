import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:ecommerce_app/features/home/cubit/products_states.dart';
import 'package:ecommerce_app/features/home/data/models/product_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductsCubit extends Cubit<ProductsState>{
  ProductsCubit(this.dio): super(InitialProductState());

  final Dio dio;
  List<ProductModel> products = [];


  Future<void> getProducts() async {
    emit(LoadingProductState());
    try{
      final res = await dio.get('https://dummyjson.com/products');
      if(res.statusCode == 200){
        products = [];
        for(var product in res.data['products']){
          products.add(ProductModel.fromJson(product));
        }
        emit(SuccessProductState(products: products));
      } else {
        emit(ErrorProductState(message: 'Something wrong with fetching data'));

      }
    } catch(e){
      emit(ErrorProductState(message: e.toString()));
    }

  }
}