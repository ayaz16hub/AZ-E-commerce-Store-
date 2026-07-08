import 'package:flutter/material.dart';

import '../../../data/model/cart_model.dart';
import '../../checkout/checkout_screen.dart';

class CartTotal extends StatelessWidget {

  final double subtotal;
  final List<CartModel> cartItems;

  const CartTotal({

    super.key,

    required this.subtotal,
    required this.cartItems,

  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding: EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius: BorderRadius.only(

          topLeft: Radius.circular(25),

          topRight: Radius.circular(25),

        ),

        boxShadow: [

          BoxShadow(

            color: Colors.black12,

            blurRadius: 10,

            offset: Offset(0, -3),

          ),

        ],

      ),

      child: Column(

        mainAxisSize: MainAxisSize.min,

        children: [

          row("Subtotal", subtotal),

          SizedBox(height: 12),

          row("Delivery", 0),

          Divider(height: 30),

          row("Total", subtotal, isTotal: true),

          SizedBox(height: 20),

          SizedBox(

            width: double.infinity,

            height: 55,

            child: ElevatedButton(

              onPressed: () {

                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder: (_) => CheckoutScreen(

                      subtotal: subtotal,
                      cartItems: cartItems,

                    ),

                  ),

                );

              },

              style: ElevatedButton.styleFrom(

                backgroundColor: Colors.green,

                shape: RoundedRectangleBorder(

                  borderRadius: BorderRadius.circular(15),

                ),

              ),

              child: Text(

                "Proceed To Checkout",

                style: TextStyle(

                  color: Colors.white,

                  fontSize: 17,

                  fontWeight: FontWeight.bold,

                ),

              ),

            ),

          ),

        ],

      ),

    );

  }

  Widget row(

      String title,

      double value, {

        bool isTotal = false,

      }) {

    return Row(

      mainAxisAlignment:

      MainAxisAlignment.spaceBetween,

      children: [

        Text(

          title,

          style: TextStyle(

            fontSize: isTotal ? 18 : 16,

            fontWeight: isTotal

                ? FontWeight.bold

                : FontWeight.w500,

          ),

        ),

        Text(

          value == 0

              ? "Free"

              : "\$${value.toStringAsFixed(2)}",

          style: TextStyle(

            fontSize: isTotal ? 18 : 16,

            fontWeight: FontWeight.bold,

            color: Colors.green,

          ),

        ),

      ],

    );

  }

}