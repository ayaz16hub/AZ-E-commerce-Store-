import 'package:az_store/features/buyer/presentation/cart/widgets/cart_total.dart';
import 'package:flutter/material.dart';

import '../../data/model/cart_model.dart';
import '../../data/repositories/cart_repository.dart';
import 'widgets/cart_item.dart';

class CartScreen extends StatelessWidget {

  CartScreen({super.key});

  final CartRepository repository = CartRepository();


  double subtotal = 0;



  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(

        title: Text("My Cart"),

        centerTitle: true,

      ),

      body: StreamBuilder<List<CartModel>>(

        stream: repository.getCartItems(),

        builder: (context, snapshot) {

          if(snapshot.connectionState ==
              ConnectionState.waiting){

            return Center(
              child: CircularProgressIndicator(),
            );

          }

          if(!snapshot.hasData ||
              snapshot.data!.isEmpty){

            return Center(

              child: Column(

                mainAxisAlignment:
                MainAxisAlignment.center,

                children: [

                  Icon(

                    Icons.shopping_cart_outlined,

                    size: 90,

                    color: Colors.grey,

                  ),

                  SizedBox(height:20),

                  Text(

                    "Your Cart Is Empty",

                    style: TextStyle(

                      fontSize:20,

                      fontWeight: FontWeight.bold,

                    ),

                  ),

                ],

              ),

            );

          }

          List<CartModel> cartItems =
          snapshot.data!;

          for (var item in cartItems) {

            subtotal += item.price * item.quantity;

          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(

                  padding: EdgeInsets.all(15),

                  itemCount: cartItems.length,

                  itemBuilder:(context,index){

                    return CartItem(

                      cart: cartItems[index],

                    );

                  },

                ),

              ),
              CartTotal(

                subtotal: subtotal,
                cartItems: cartItems,

              ),
            ],
          );

        },

      ),

    );

  }

}