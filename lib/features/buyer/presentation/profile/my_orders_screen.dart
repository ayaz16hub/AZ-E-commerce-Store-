import 'package:flutter/material.dart';

import '../../data/model/order_model.dart';
import '../../data/repositories/order_repository.dart';
import 'order_details_screen.dart';

class MyOrdersScreen extends StatelessWidget {

  MyOrdersScreen({super.key});

  final OrderRepository repository =
  OrderRepository();

  Color statusColor(String status) {

    switch (status) {

      case "Accepted":
        return Colors.green;

      case "Rejected":
        return Colors.red;

      default:
        return Colors.orange;

    }

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text("My Orders"),

      ),

      body: StreamBuilder<List<OrderModel>>(

        stream: repository.getBuyerOrders(),

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(

              child: CircularProgressIndicator(),

            );

          }

          if (!snapshot.hasData ||
              snapshot.data!.isEmpty) {

            return const Center(

              child: Text("No Orders"),

            );

          }

          List<OrderModel> orders =
          snapshot.data!;

          return ListView.builder(

            padding: const EdgeInsets.all(15),

            itemCount: orders.length,

            itemBuilder: (context, index) {

              OrderModel order =
              orders[index];

              return Card(

                color: Colors.white,
                margin:
                const EdgeInsets.only(bottom: 15),

                child: ListTile(

                  leading: ClipRRect(

                    borderRadius: BorderRadius.circular(12),

                    child: Image.network(

                      order.items.first.imageUrl,

                      width: 60,

                      height: 60,

                      fit: BoxFit.cover,

                    ),

                  ),

                  title: Text(order.buyerName),

                  subtitle: Column(

                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      Text(
                          "Total : \$${order.total.toStringAsFixed(2)}"),

                      const SizedBox(height: 5),

                      Chip(

                        backgroundColor:
                        statusColor(order.status)
                            .withOpacity(.2),

                        label: Text(

                          order.status,

                          style: TextStyle(

                            color: statusColor(
                                order.status),

                            fontWeight:
                            FontWeight.bold,

                          ),

                        ),

                      ),

                    ],

                  ),

                  trailing: const Icon(

                    Icons.arrow_forward_ios,

                    size: 18,

                  ),

                  onTap: () {

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder: (_) =>
                            OrderDetailsScreen(

                              order: order,

                            ),

                      ),

                    );

                  },

                ),

              );

            },

          );

        },

      ),

    );

  }

}