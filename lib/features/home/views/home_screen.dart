import 'package:dio/dio.dart';
import 'package:ecommerce_app/features/home/cubit/products_cubit.dart';
import 'package:ecommerce_app/features/home/cubit/products_states.dart';
import 'package:ecommerce_app/features/home/widgets/product_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context){
        return ProductsCubit(Dio())..getProducts();
      },
      child: BlocConsumer<ProductsCubit, ProductsState>(
        listener: (context, state){},
        builder: (context, state){
          final cubit = BlocProvider.of<ProductsCubit>(context);
          return Scaffold(
            body: SafeArea(
                child:
                    state is LoadingProductState ? Center(child: CircularProgressIndicator())
                        :
                        state is ErrorProductState ? Center(child: Text(state.message))
                            :
                            state is SuccessProductState ? state.products.isEmpty ?
            Center(child: Text('No products yet'))
            :
                    Padding(padding: const EdgeInsets.all(50),
                  child: Column(
                    children: [
                      SizedBox(height: 25,),
                      Expanded(
                          child: GridView.builder(
                              itemCount: state.products.length,
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 1,
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 20,
                                  mainAxisExtent: 350
                              ),
                              itemBuilder: (context, index){
                                return ProductItem(
                                    imageUrl: state.products[index].imageUrl ?? 'https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/1.webp',
                                    name: state.products[index].title ?? 'No title',
                                    price: state.products[index].price ?? 0,
                                    content: state.products[index].description ?? 'No description added'
                                );
                              })
                      )
                    ],
                  ),
                ): SizedBox()
            ),
          );
        },
      ),
    );
  }
}
