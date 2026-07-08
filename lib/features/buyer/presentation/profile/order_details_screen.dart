import 'package:flutter/material.dart';

import '../../data/model/order_model.dart';

class OrderDetailsScreen extends StatelessWidget {

  final OrderModel order;

  const OrderDetailsScreen({

    super.key,

    required this.order,

  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text("Order Details"),

        centerTitle: true,

      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(

              "Delivery Address",

              style: TextStyle(

                fontSize: 22,

                fontWeight: FontWeight.bold,

              ),

            ),

            const SizedBox(height: 15),

            Card(
              color: Colors.white,

              child: Padding(

                padding: const EdgeInsets.all(18),

                child: Column(

                  children: [

                    infoRow(
                      Icons.person,
                      "Buyer",
                      order.buyerName,
                    ),

                    const SizedBox(height: 15),

                    infoRow(
                      Icons.phone,
                      "Phone",
                      order.buyerPhone,
                    ),

                    const SizedBox(height: 15),

                    infoRow(
                      Icons.location_city,
                      "City",
                      order.city,
                    ),

                    const SizedBox(height: 15),

                    infoRow(
                      Icons.home,
                      "Address",
                      order.address,
                    ),

                    const SizedBox(height: 15),

                    infoRow(
                      Icons.local_post_office,
                      "Postal Code",
                      order.postalCode,
                    ),

                  ],

                ),

              ),

            ),

            const SizedBox(height: 30),

            const Text(

              "Ordered Products",

              style: TextStyle(

                fontSize: 22,

                fontWeight: FontWeight.bold,

              ),

            ),

            const SizedBox(height: 15),

            ...order.items.map(

                  (item) => Card(
                    color: Colors.white,

                child: ListTile(

                  leading: const Icon(
                    Icons.shopping_bag,
                  ),

                  title: Text(item.productName),

                  subtitle: Text(
                    "Qty : ${item.quantity}",
                  ),

                  trailing: Text(

                    "\$${item.price}",

                    style: const TextStyle(

                      color: Colors.green,

                      fontWeight: FontWeight.bold,

                    ),

                  ),

                ),

              ),

            ),

            const SizedBox(height: 30),

            const Text(

              "Payment Summary",

              style: TextStyle(

                fontSize: 22,

                fontWeight: FontWeight.bold,

              ),

            ),

            const SizedBox(height: 15),

            Card(
              color: Colors.white,

              child: Padding(

                padding: const EdgeInsets.all(18),

                child: Column(

                  children: [

                    summaryRow(
                      "Subtotal",
                      order.subtotal,
                    ),

                    const SizedBox(height: 10),

                    summaryRow(
                      "Delivery",
                      order.deliveryFee,
                    ),

                    const Divider(),

                    summaryRow(
                      "Total",
                      order.total,
                      isTotal: true,
                    ),

                    const SizedBox(height: 15),

                    Row(

                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,

                      children: [

                        const Text(

                          "Status",

                          style: TextStyle(

                            fontSize: 17,

                            fontWeight: FontWeight.bold,

                          ),

                        ),

                        Chip(

                          label: Text(order.status),

                        ),

                      ],

                    ),

                  ],

                ),

              ),

            ),

          ],

        ),

      ),

    );

  }

  Widget infoRow(

      IconData icon,

      String title,

      String value) {

    return Row(

      children: [

        Icon(icon,color: Colors.green),

        const SizedBox(width: 15),

        Text(

          "$title : ",

          style: const TextStyle(

            fontWeight: FontWeight.bold,

          ),

        ),

        Expanded(

          child: Text(value),

        ),

      ],

    );

  }

  Widget summaryRow(

      String title,

      double value,

      {bool isTotal = false}) {

    return Row(

      mainAxisAlignment:
      MainAxisAlignment.spaceBetween,

      children: [

        Text(

          title,

          style: TextStyle(

            fontSize: isTotal ? 18 : 16,

            fontWeight: FontWeight.bold,

          ),

        ),

        Text(

          "\$${value.toStringAsFixed(2)}",

          style: TextStyle(

            color: Colors.green,

            fontSize: isTotal ? 18 : 16,

            fontWeight: FontWeight.bold,

          ),

        ),

      ],

    );

  }

}