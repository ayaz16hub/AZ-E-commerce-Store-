import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../buyer/data/model/order_model.dart';
import '../../data/repositories/seller_order_repository.dart';

class SellerOrderDetailsScreen extends StatefulWidget {

  final OrderModel order;

  SellerOrderDetailsScreen({

    super.key,

    required this.order,

  });



  @override
  State<SellerOrderDetailsScreen> createState() => _SellerOrderDetailsScreenState();
}

final SellerOrderRepository repository = SellerOrderRepository();

bool isLoading = false;

class _SellerOrderDetailsScreenState extends State<SellerOrderDetailsScreen> {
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

              "Buyer Information",

              style: TextStyle(

                fontSize: 22,

                fontWeight: FontWeight.bold,

              ),

            ),

            const SizedBox(height: 20),

            Card(

              color: Colors.white,
              shape: RoundedRectangleBorder(

                borderRadius: BorderRadius.circular(15),

              ),

              child: Padding(

                padding: const EdgeInsets.all(18),

                child: Column(

                  children: [

                    infoRow(Icons.person,
                        "Buyer", widget.order.buyerName),

                    const SizedBox(height: 15),

                    infoRow(Icons.phone,
                        "Phone", widget.order.buyerPhone),

                    const SizedBox(height: 15),

                    infoRow(Icons.location_city,
                        "City", widget.order.city),

                    const SizedBox(height: 15),

                    infoRow(Icons.home,
                        "Address", widget.order.address),

                    const SizedBox(height: 15),

                    infoRow(Icons.local_post_office,
                        "Postal Code",
                        widget.order.postalCode),

                  ],

                ),

              ),

            ),

            const SizedBox(height: 30),

            const Text(

              "Order Summary",

              style: TextStyle(

                fontSize: 22,

                fontWeight: FontWeight.bold,

              ),

            ),

            const SizedBox(height: 15),

            Card(

              color: Colors.white,
              shape: RoundedRectangleBorder(

                borderRadius: BorderRadius.circular(15),

              ),

              child: Padding(

                padding: const EdgeInsets.all(18),

                child: Column(

                  children: [

                    summaryRow(
                        "Subtotal",
                        widget.order.subtotal),

                    const SizedBox(height: 10),

                    summaryRow(
                        "Delivery",
                        widget.order.deliveryFee),

                    const Divider(height: 25),

                    summaryRow(
                        "Total",
                        widget.order.total,
                        isTotal: true),

                    const SizedBox(height: 15),

                    Row(

                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,

                      children: [

                        const Text(

                          "Status",

                          style: TextStyle(

                            fontWeight: FontWeight.bold,

                            fontSize: 17,

                          ),

                        ),

                        Chip(

                          backgroundColor:
                          widget.order.status == "Pending"

                              ? Colors.orange.shade100
                              : Colors.green.shade100,

                          label: Text(widget.order.status),

                        ),

                      ],

                    )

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

            ...widget.order.items.map(

                  (item) => Card(
                    color: Colors.white,

                child: ListTile(

                  leading: const Icon(

                      Icons.shopping_bag),

                  title: Text(item.productName),

                  subtitle: Text(

                      "Quantity : ${item.quantity}"),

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

            const SizedBox(height: 40),

            Row(

              children: [

                Expanded(

                  child: ElevatedButton(

                    style: ElevatedButton.styleFrom(

                      backgroundColor: Colors.red,

                      foregroundColor: Colors.white,

                    ),

                    onPressed: isLoading
                        ? null
                        : () async {

                      setState(() {

                        isLoading = true;

                      });

                      await repository.updateStatus(

                        orderId: widget.order.orderId,

                        status: "Rejected",

                      );

                      setState(() {

                        isLoading = false;

                      });

                      Navigator.pop(context);

                    },

                    child: const Text("Reject"),

                  ),

                ),

                const SizedBox(width: 15),

                Expanded(

                  child: ElevatedButton(

                    style: ElevatedButton.styleFrom(

                      backgroundColor: Colors.green,

                      foregroundColor: Colors.white,

                    ),

                    onPressed: isLoading
                        ? null
                        : () async {

                      setState(() {

                        isLoading = true;

                      });

                      await repository.updateStatus(

                        orderId: widget.order.orderId,

                        status: "Accepted",

                      );

                      setState(() {

                        isLoading = false;

                      });

                      Navigator.pop(context);

                    },

                    child: const Text("Accept"),

                  ),

                ),

              ],

            ),

            const SizedBox(height: 30),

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

            fontSize: isTotal ? 18 : 16,

            color: Colors.green,

            fontWeight: FontWeight.bold,

          ),

        ),

      ],

    );

  }
}