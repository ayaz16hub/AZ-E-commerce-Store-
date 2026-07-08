import 'package:flutter/material.dart';

import '../../../../core/model/product_model.dart';
import '../../data/repositories/product_repository.dart';

class MyProductsScreen extends StatelessWidget {
  MyProductsScreen({super.key});

  final ProductRepository repository = ProductRepository();

  Future<void> showDeleteDialog(

      BuildContext context,

      ProductModel product,

      ) async {

    bool? confirm = await showDialog(

      context: context,

      builder: (_) {

        return AlertDialog(

          title: const Text("Delete Product"),

          content: const Text(
            "Are you sure you want to delete this product?",
          ),

          actions: [

            TextButton(

              onPressed: () {

                Navigator.pop(context, false);

              },

              child: const Text("Cancel"),

            ),

            ElevatedButton(

              onPressed: () {

                Navigator.pop(context, true);

              },

              child: const Text("Delete"),

            ),

          ],

        );

      },

    );

    if (confirm == true) {

      await repository.deleteProduct(
        product.productId,
      );

      if (context.mounted) {

        ScaffoldMessenger.of(context).showSnackBar(

          const SnackBar(

            content: Text(
              "Product Deleted Successfully",
            ),

          ),

        );

      }

    }

  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Products"),
      ),

      body: StreamBuilder<List<ProductModel>>(
        stream: repository.getSellerProducts(),

        builder: (context, snapshot) {

          if (snapshot.hasError) {
            return Center(
              child: Text(snapshot.error.toString()),
            );
          }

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
                "No Products Found",
                style: TextStyle(
                  fontSize: 18,
                ),
              ),
            );
          }

          List<ProductModel> products =
          snapshot.data!;

          return ListView.builder(

            padding: const EdgeInsets.all(15),

            itemCount: products.length,

            itemBuilder: (context, index) {

              ProductModel product =
              products[index];

              return Card(
                color: Colors.white,

                margin:
                const EdgeInsets.only(bottom: 15),

                child: ListTile(

                  leading: ClipRRect(

                    borderRadius:
                    BorderRadius.circular(10),

                    child: Image.network(

                      product.imageUrl,

                      width: 60,

                      height: 60,

                      fit: BoxFit.cover,

                    ),

                  ),

                  title: Text(product.productName),

                  subtitle: Text(
                    "\$${product.price}",
                  ),

                  trailing: Row(

                    mainAxisSize: MainAxisSize.min,

                    children: [

                      IconButton(

                        onPressed: () {

                          // Edit

                        },

                        icon: const Icon(

                          Icons.edit,

                          color: Colors.blue,

                        ),

                      ),

                      IconButton(

                        onPressed: () {

                          showDeleteDialog(

                            context,

                            product,

                          );

                        },

                        icon: const Icon(

                          Icons.delete,

                          color: Colors.red,

                        ),

                      ),

                    ],

                  ),

                ),

              );

            },

          );

        },

      ),

    );
  }
}