
import 'package:depi/productsDetails.dart';
import 'package:depi/wishlist_State.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WishlistCubit extends Cubit<WishlistState>{
  WishlistCubit(): super (WishlistState([]));

  void addProduct(Products product){
    emit(WishlistState([...state.products,product]));
  }

  void removeProduct(Products product){
    emit(WishlistState(state.products..remove(product)));
  }

  bool isInWishlist(Products product) {
    return state.products.contains(product);
  }


}