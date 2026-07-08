import 'package:az_store/features/seller/presentation/orders/seller_order_details_screen.dart';
import 'package:flutter/material.dart';

import '../../data/repositories/seller_order_repository.dart';
import '../../../buyer/data/model/order_model.dart';

class SellerOrdersScreen extends StatelessWidget {

  SellerOrdersScreen({super.key});

  final SellerOrderRepository repository =
  SellerOrderRepository();



  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text("Orders"),

        centerTitle: true,

      ),

      body: StreamBuilder<List<OrderModel>>(

        stream: repository.getSellerOrders(),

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

              child: Text(

                "No Orders Yet",

                style: TextStyle(fontSize: 18),

              ),

            );

          }

          List<OrderModel> orders =
          snapshot.data!;

          return ListView.builder(

            padding: const EdgeInsets.all(15),

            itemCount: orders.length,

            itemBuilder: (context, index) {

              OrderModel order = orders[index];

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

                  title: Text(order.items.first.productName),

                  subtitle: Column(

                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      Text("Buyer: ${order.buyerName}"),

                      Text(order.city),
                      Text("Status: ${order.status}"),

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

                        builder: (_) => SellerOrderDetailsScreen(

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