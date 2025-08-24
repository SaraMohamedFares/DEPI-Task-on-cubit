import 'package:depi/cart_State.dart';
import 'package:depi/productsDetails.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartCubit extends Cubit<CartState>{
  CartCubit(): super (CartState([]));

  void addProduct(Products product){
    emit(CartState([...state.products,product]));
  }

  void removeProduct(Products product){
    emit(CartState(state.products..remove(product)));
  }

  void clear (){
    emit(CartState([]));
  }


}