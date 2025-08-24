import 'package:depi/cartModel.dart';
import 'package:depi/cart_Cubit.dart';
import 'package:depi/cart_Screen.dart';
import 'package:depi/wishlistModel.dart';
import 'package:depi/wishlist_Cubit.dart';
import 'package:depi/wishlist_State.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true,title: Text('Wishlist'),
        actions: [ IconButton(
            onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>CartScreen()));
            },
            icon: Icon(Icons.shopping_cart)
        ),
        ],),
      body: BlocBuilder<WishlistCubit,WishlistState>(
          builder: (context,state) {

            return  state.products.isEmpty
                ? Center(child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.favorite,color: Colors.grey,size: 80,),
                SizedBox(height: 10,),
                Text("Your Wishlist Is Empty",style: TextStyle(fontSize: 20,color: Colors.grey,),),
              ],
            )
            )
                : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                      itemCount: state.products.length,
                      itemBuilder: (context,index)=>Padding(

                        padding: const EdgeInsets.all(8.0),
                        child: Card(
                          child: ListTile(
                            leading: Icon(Icons.favorite,color: Colors.red,),
                            title: Text(state.products[index].name,),
                            subtitle: Text('\$${state.products[index].price}'),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(onPressed: (){
                                  context.read<WishlistCubit>().removeProduct(state.products[index]);
                                }, icon: Icon(Icons.delete_outline)),
                                IconButton(onPressed: (){
                                  context.read<CartCubit>().addProduct(state.products[index]);
                                  context.read<WishlistCubit>().removeProduct(state.products[index]);
                                }, icon: Icon(Icons.add_shopping_cart_outlined)),
                              ],
                            ),
                            
                          ),
                        ),
                      )
                  ),
                ),

              ],
            );
          }
      ),
    );
  }
}
