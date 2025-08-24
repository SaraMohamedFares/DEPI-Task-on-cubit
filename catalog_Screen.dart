import 'package:depi/cartModel.dart';
import 'package:depi/cart_Cubit.dart';
import 'package:depi/cart_Screen.dart';
import 'package:depi/cart_State.dart';
import 'package:depi/productsDetails.dart';
import 'package:depi/wishlistModel.dart';
import 'package:depi/wishlist_Cubit.dart';
import 'package:depi/wishlist_Screen.dart';
import 'package:depi/wishlist_State.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CatalogScreen extends StatelessWidget {
  CatalogScreen({super.key});

  final productList = [
    Products(1, 'Wireless Headphones', 99.99),
    Products(2, 'Smart Watch', 199.99),
    Products(3, 'Portable Charger', 39.99),
    Products(4, 'Bluetooth Speaker', 79.99),
    Products(5, 'Fitness Tracker', 59.99),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Catalog"), actions: [
        IconButton(
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => WishlistScreen()));
            },
            icon: Icon(Icons.favorite)),

           Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => CartScreen()));
                  },
                  icon: Icon(Icons.shopping_cart)),
              // if (cart.products.isNotEmpty)
                Positioned(
                  left: 0,
                  top: -2,
                  child: Container(
                    padding: EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.deepOrange,
                      shape: BoxShape.circle,
                    ),
                    child: BlocBuilder<CartCubit,CartState>(
                      builder: (context,state) {
                        return Text(
                          state.products.length.toString(),
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        );
                      }
                    ),
                  ),
                ),
            ],
          ),
      ]),
      body: ListView.builder(
          itemCount: productList.length,
          itemBuilder: (context, index) {
            final product = productList[index];
            return Card(
              child: ListTile(
                leading: Icon(Icons.shopping_bag, size: 40),
                title: Text(product.name),
                subtitle: Text('\$${product.price}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    BlocBuilder<WishlistCubit, WishlistState>(
                      builder: (context, state) {
                        final isInWishlist = state.products.contains(product);
                        return IconButton(
                          onPressed: () {
                            isInWishlist
                                ? context.read<WishlistCubit>().removeProduct(product)
                                : context.read<WishlistCubit>().addProduct(
                                product);
                          },
                          icon: Icon(
                            isInWishlist ? Icons.favorite : Icons
                                .favorite_border,
                            color: isInWishlist ? Colors.red : null,
                          ),
                        );
                      },
                    ),
                    IconButton(
                        onPressed: () {
                          context.read<CartCubit>().addProduct(product);
                        },
                        icon: Icon(Icons.add_shopping_cart))
                  ],
                ),
              ),
            );
          }),
    );
  }
}
