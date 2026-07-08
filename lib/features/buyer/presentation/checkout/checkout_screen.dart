import 'package:flutter/material.dart';

import '../../data/model/cart_model.dart';
import '../../data/model/order_item_model.dart';
import '../../data/repositories/cart_repository.dart';
import '../../data/repositories/order_repository.dart';

class CheckoutScreen extends StatefulWidget {
  final double subtotal;
  final List<CartModel> cartItems;


  const CheckoutScreen({
    super.key,
    required this.subtotal,
    required this.cartItems,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {

  final TextEditingController nameController =
  TextEditingController();

  final TextEditingController phoneController =
  TextEditingController();

  final TextEditingController cityController =
  TextEditingController();

  final TextEditingController addressController =
  TextEditingController();

  final TextEditingController postalController =
  TextEditingController();


  final OrderRepository orderRepository = OrderRepository();

  final CartRepository cartRepository = CartRepository();

  bool isLoading = false;

  @override
  void dispose() {

    nameController.dispose();
    phoneController.dispose();
    cityController.dispose();
    addressController.dispose();
    postalController.dispose();

    super.dispose();

  }

  @override
  Widget build(BuildContext context) {

    double delivery = 10;

    double total = widget.subtotal + delivery;

    return Scaffold(

      appBar: AppBar(

        title: const Text("Checkout"),

        centerTitle: true,

      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(

              controller: nameController,

              decoration: const InputDecoration(

                labelText: "Full Name",

                border: OutlineInputBorder(),

              ),

            ),

            const SizedBox(height: 15),

            TextField(

              controller: phoneController,

              keyboardType: TextInputType.phone,

              decoration: const InputDecoration(

                labelText: "Phone Number",

                border: OutlineInputBorder(),

              ),

            ),

            const SizedBox(height: 15),

            TextField(

              controller: cityController,

              decoration: const InputDecoration(

                labelText: "City",

                border: OutlineInputBorder(),

              ),

            ),

            const SizedBox(height: 15),

            TextField(

              controller: addressController,

              maxLines: 2,

              decoration: const InputDecoration(

                labelText: "Complete Address",

                border: OutlineInputBorder(),

              ),

            ),

            const SizedBox(height: 15),

            TextField(

              controller: postalController,

              keyboardType: TextInputType.number,

              decoration: const InputDecoration(

                labelText: "Postal Code",

                border: OutlineInputBorder(),

              ),

            ),

            const SizedBox(height: 30),

            Card(
              color: Colors.white,

              child: Padding(

                padding: const EdgeInsets.all(15),

                child: Column(

                  children: [

                    row("Subtotal", widget.subtotal),

                    const SizedBox(height: 10),

                    row("Delivery", delivery),

                    const Divider(),

                    row("Total",total),

                  ],

                ),

              ),

            ),

            const SizedBox(height: 30),

            SizedBox(

              width: double.infinity,

              height: 55,

              child: ElevatedButton(

                style: ElevatedButton.styleFrom(backgroundColor: Colors.green,foregroundColor: Colors.white),
                onPressed: ()  async {

                  if (nameController.text.isEmpty ||
                      phoneController.text.isEmpty ||
                      cityController.text.isEmpty ||
                      addressController.text.isEmpty ||
                      postalController.text.isEmpty) {

                    ScaffoldMessenger.of(context).showSnackBar(

                      const SnackBar(
                        content: Text("Fill all fields"),
                      ),

                    );

                    return;
                  }
                  setState(() {
                    isLoading = true;
                  });

                  List<CartModel> cartItems =
                  await cartRepository.getCartItemsOnce();

                  List<OrderItemModel> orderItems =
                  orderRepository.convertCartToOrderItems(cartItems);

                  await orderRepository.placeMultiSellerOrder(

                    items: orderItems,

                    buyerName: nameController.text,

                    buyerPhone: phoneController.text,

                    city: cityController.text,

                    address: addressController.text,

                    postalCode: postalController.text,

                  );

                  await cartRepository.clearCart();

                  setState(() {
                    isLoading = false;
                  });

                  ScaffoldMessenger.of(context).showSnackBar(

                    const SnackBar(

                      backgroundColor: Colors.green,

                      content: Text("Order Placed Successfully 🎉"),

                    ),

                  );

                  Navigator.popUntil(
                    context,
                        (route) => route.isFirst,
                  );

                },

                child: const Text(

                  "Place Order",

                ),

              ),

            )

          ],

        ),

      ),

    );

  }

  Widget row(String title, double value){

    return Row(

      mainAxisAlignment:
      MainAxisAlignment.spaceBetween,

      children: [

        Text(title),

        Text("\$$value"),

      ],

    );

  }

}