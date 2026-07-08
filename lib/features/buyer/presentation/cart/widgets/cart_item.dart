import 'package:flutter/material.dart';

import '../../../data/model/cart_model.dart';
import '../../../data/repositories/cart_repository.dart';

class CartItem extends StatelessWidget {

  final CartRepository repository = CartRepository();
  final CartModel cart;

  CartItem({

    super.key,

    required this.cart,

  });

  @override
  Widget build(BuildContext context) {

    return Card(
      color: Colors.white,

      margin: EdgeInsets.only(bottom:15),

      elevation:2,

      shape: RoundedRectangleBorder(

        borderRadius:
        BorderRadius.circular(15),

      ),

      child: Padding(

        padding: EdgeInsets.all(12),

        child: Row(

          children: [

            ClipRRect(

              borderRadius:
              BorderRadius.circular(12),

              child: Image.network(

                cart.imageUrl,

                width:90,

                height:90,

                fit: BoxFit.cover,

              ),

            ),

            SizedBox(width:15),

            Expanded(

              child: Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Text(

                    cart.productName,

                    style: TextStyle(

                      fontSize:18,

                      fontWeight: FontWeight.bold,

                    ),

                  ),

                  SizedBox(height:8),

                  Text(

                    "\$${cart.price}",

                    style: TextStyle(

                      color: Colors.green,

                      fontSize:16,

                      fontWeight: FontWeight.bold,

                    ),

                  ),

                  SizedBox(height:8),

                  Row(

                    children: [

                      InkWell(

                        onTap: () {

                          repository.decreaseQuantity(cart);

                        },

                        child: Container(

                          padding: EdgeInsets.all(5),

                          decoration: BoxDecoration(

                            color: Colors.grey.shade200,

                            borderRadius: BorderRadius.circular(6),

                          ),

                          child: Icon(

                            Icons.remove,

                            size: 18,

                          ),

                        ),

                      ),

                      SizedBox(width: 12),

                      Text(

                        cart.quantity.toString(),

                        style: TextStyle(

                          fontWeight: FontWeight.bold,

                          fontSize: 16,

                        ),

                      ),

                      SizedBox(width: 12),

                      InkWell(

                        onTap: () {

                          if (cart.quantity < cart.stock) {

                            repository.increaseQuantity(cart);

                          }

                        },

                        child: Container(

                          padding: EdgeInsets.all(5),

                          decoration: BoxDecoration(

                            color: Colors.grey.shade200,

                            borderRadius: BorderRadius.circular(6),

                          ),

                          child: Icon(

                            Icons.add,

                            size: 18,

                          ),

                        ),

                      ),

                    ],

                  ),

                ],

              ),

            ),

            IconButton(

              onPressed: () {

                repository.deleteCartItem(

                  cart.cartId,

                );

              },

              icon: Icon(

                Icons.delete,

                color: Colors.red,

              ),

            ),

          ],

        ),

      ),

    );

  }

}